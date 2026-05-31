//
//  RFC3339Formatter.swift
//  TukTuk
//
//  Copyright © 2024 Ozon. All rights reserved.
//

import Foundation

// MARK: - RFC3339Formatter

// swiftlint:disable:next type_body_length
final class RFC3339Formatter: IStringToDateFormatter {
    // MARK: - Nested Types

    private enum ZoneDirection {
        case plus
        case minus

        // MARK: - Computed Properties

        var multiplier: Int {
            switch self {
            case .plus:
                return 1

            case .minus:
                return -1
            }
        }
    }

    private enum Field {
        case year
        case month
        case day
        case hour
        case minute
        case second
        case secondFrac
        case zoneHour
        case zoneMinute
    }

    private enum Component: UInt8 {
        case n0 = 0x30
        case colon = 0x3A
        case dash = 0x2D
        case tee = 0x54
        case plus = 0x2B
        case period = 0x2E
        case zed = 0x5A
    }

    private struct ParseState {
        var field = Field.year
        var year = 0
        var month = 0
        var day = 0
        var hour = 0
        var minute = 0
        var second = 0
        var secondFraction = 0
        var secondFractionDigits = 0
        var zoneDirection = ZoneDirection.plus
        var zoneHour = 0
        var zoneMinute = 0
        var count = 0
    }

    /// `Parts` contains the parsed fields from a time stamp.
    private struct Parts {
        // MARK: - Properties

        private let calendar = Calendar(identifier: .gregorian)
        /// The year.
        private let year: Int
        /// The month (1–12).
        private let month: Int
        /// The day (1–31).
        private let day: Int
        /// The hour (0–23).
        private let hour: Int
        /// The minute (0–59).
        private let minute: Int
        /// The second (0–60).
        private let second: Int
        /// Subsecond fraction. `03.1234` as the second and fraction results in `1234` in this field. See ``secondFractionDigits``
        /// for
        /// the number of digits after the period.
        private let secondFraction: Int
        /// Number of subsecond fraction digits in the time stamp (0–10).
        private let secondFractionDigits: Int
        /// Time zone in minutes (-1439–1439).
        private let zone: Int

        // MARK: - Computed Properties

        /// Parts as a `Date` value.
        public var date: Date {
            var t = tm(
                tm_sec: Int32(second),
                tm_min: Int32(minute),
                tm_hour: Int32(hour),
                tm_mday: Int32(day),
                tm_mon: Int32(month - 1),
                tm_year: Int32(year - 1900),
                tm_wday: 0,
                tm_yday: 0,
                tm_isdst: 0,
                tm_gmtoff: 0,
                tm_zone: nil
            )
            let timet = timegm(&t)
            let offsetTimet = timet - zoneSeconds
            var timeInterval = TimeInterval(offsetTimet)
            timeInterval += TimeInterval(nanosecond) / 1_000_000_000
            return Date(timeIntervalSince1970: timeInterval)
        }

        /// The fractional second value in nanoseconds.
        private var nanosecond: Int {
            let nanoZeroes = 9
            return secondFraction * power10(nanoZeroes - secondFractionDigits)
        }

        /// Time zone in seconds.
        private var zoneSeconds: Int {
            zone * 60
        }

        // MARK: - Init

        init(_ ps: ParseState) {
            year = ps.year
            month = ps.month
            day = ps.day
            hour = ps.hour
            minute = ps.minute
            second = ps.second
            secondFraction = ps.secondFraction
            secondFractionDigits = ps.secondFractionDigits
            zone = ps.zoneDirection.multiplier * (ps.zoneHour * 60 + ps.zoneMinute)
        }

        // MARK: - Functions

        private func power10(_ n: Int) -> Int {
            var out = 1
            for _ in 0..<n {
                out *= 10
            }
            return out
        }
    }

    // MARK: - Functions

    func toDate(_ string: String?) -> Date? {
        guard let string,
              let parts = parse(string) else {
            return nil
        }

        return parts.date
    }

    /// Parse a `StringProtocol` into ``Parts``.
    ///
    /// - SeeAlso: ``parse(_:)-9on3x``
    private func parse(_ string: some StringProtocol) -> Parts? {
        parse(string.utf8)
    }

    /// Parse a sequence of `UInt8` values into ``Parts``.
    ///
    /// - SeeAlso: ``parse(_:)-89jso``
    private func parse(_ seq: some Sequence<UInt8>) -> Parts? {
        var state = ParseState()

        for element in seq {
            switch state.field {
            case .year:
                if state.count == 4 {
                    if element == Component.dash.rawValue {
                        state.field = .month
                        state.count = 0
                    } else {
                        return nil
                    }
                } else if let num = parseDigit(element) {
                    state.year = addDigit(num, to: state.year)
                    state.count += 1
                } else {
                    return nil
                }

            case .month:
                if state.count == 2 {
                    if element == Component.dash.rawValue {
                        guard checkMonth(state.month) else {
                            return nil
                        }
                        state.field = .day
                        state.count = 0
                    } else {
                        return nil
                    }
                } else if let num = parseDigit(element) {
                    state.month = addDigit(num, to: state.month)
                    state.count += 1
                } else {
                    return nil
                }

            case .day:
                if state.count == 2 {
                    if element == Component.tee.rawValue {
                        guard checkDay(state.day) else {
                            return nil
                        }
                        state.field = .hour
                        state.count = 0
                    } else {
                        return nil
                    }
                } else if let num = parseDigit(element) {
                    state.day = addDigit(num, to: state.day)
                    state.count += 1
                } else {
                    return nil
                }

            case .hour:
                if state.count == 2 {
                    if element == Component.colon.rawValue {
                        state.field = .minute
                        state.count = 0
                    } else {
                        return nil
                    }
                } else if let num = parseDigit(element) {
                    state.hour = addDigit(num, to: state.hour)
                    guard checkHour(state.hour) else {
                        return nil
                    }
                    state.count += 1
                } else {
                    return nil
                }

            case .minute:
                if state.count == 2 {
                    if element == Component.colon.rawValue {
                        state.field = .second
                        state.count = 0
                    } else {
                        return nil
                    }
                } else if let num = parseDigit(element) {
                    state.minute = addDigit(num, to: state.minute)
                    guard checkMinute(state.minute) else {
                        return nil
                    }
                    state.count += 1
                } else {
                    return nil
                }

            case .second:
                if state.count == 2 {
                    if element == Component.period.rawValue {
                        state.field = .secondFrac
                        state.count = 0
                    } else if element == Component.plus.rawValue {
                        state.field = .zoneHour
                        state.zoneDirection = .plus
                        state.count = 0
                    } else if element == Component.dash.rawValue {
                        state.field = .zoneHour
                        state.zoneDirection = .minus
                        state.count = 0
                    } else if element == Component.zed.rawValue {
                        return Parts(state)
                    } else {
                        return nil
                    }
                } else if let num = parseDigit(element) {
                    state.second = addDigit(num, to: state.second)
                    guard checkSecond(state.second) else {
                        return nil
                    }
                    state.count += 1
                } else {
                    return nil
                }

            case .secondFrac:
                if let num = parseDigit(element) {
                    if state.secondFractionDigits >= 10 {
                        return nil
                    }
                    state.secondFraction = addDigit(num, to: state.secondFraction)
                    state.secondFractionDigits += 1
                } else if state.secondFractionDigits == 0 {
                    return nil
                } else if element == Component.plus.rawValue {
                    state.field = .zoneHour
                } else if element == Component.dash.rawValue {
                    state.field = .zoneHour
                    state.zoneDirection = .minus
                } else if element == Component.zed.rawValue {
                    return Parts(state)
                } else {
                    return nil
                }

            case .zoneHour:
                if state.count == 2 {
                    if element == Component.colon.rawValue {
                        state.field = .zoneMinute
                        state.count = 0
                    } else {
                        return nil
                    }
                } else if let num = parseDigit(element) {
                    state.zoneHour = addDigit(num, to: state.zoneHour)
                    guard checkHour(state.zoneHour) else {
                        return nil
                    }
                    state.count += 1
                } else {
                    return nil
                }

            case .zoneMinute:
                if state.count == 2 {
                    return Parts(state)
                } else if let num = parseDigit(element) {
                    state.zoneMinute = addDigit(num, to: state.zoneMinute)
                    guard checkMinute(state.zoneMinute) else {
                        return nil
                    }
                    state.count += 1
                } else {
                    return nil
                }
            }
        }

        if case .zoneMinute = state.field, state.count == 2 {
            return Parts(state)
        }
        return nil
    }

    private func parseDigit(_ source: UInt8) -> Int? {
        let value = source &- Component.n0.rawValue
        return value < 10 ? Int(value) : nil
    }

    private func checkYear(_ year: Int) -> Bool {
        year >= 0 && year < 10000
    }

    private func checkMonth(_ month: Int) -> Bool {
        month > 0 && month < 13
    }

    private func checkDay(_ day: Int) -> Bool {
        day > 0 && day < 32
    }

    private func checkHour(_ hour: Int) -> Bool {
        hour >= 0 && hour < 24
    }

    private func checkMinute(_ minute: Int) -> Bool {
        minute >= 0 && minute < 60
    }

    private func checkSecond(_ second: Int) -> Bool {
        second >= 0 && second < 61
    }

    private func addDigit(_ num: Int, to target: Int) -> Int {
        target * 10 + num
    }
}
