//
//  StringToDateFormattersTest.swift
//  TukTuk
//
//  Copyright © 2024 Ozon. All rights reserved.
//

import TukTukUtils
import XCTest

// MARK: - StringToDateFormattersTest

final class StringToDateFormattersTest: XCTestCase {}

// MARK: RFC3339 to Date

extension StringToDateFormattersTest {
    func test_rfc3339_string_without_time_zone() {
        let inputString = "2024-01-31T14:11:06.474Z"
        let date = StringToDateFormatters.rfc3339.toDate(inputString)!
        let expectedTimeInterval = TimeInterval(1_706_710_266.474)
        let receivedTimeInterval = date.timeIntervalSince1970

        XCTAssertEqual(expectedTimeInterval, receivedTimeInterval)
    }

    func test_rfc3339_string_with_positive_time_zone() {
        let inputString = "2021-07-29T18:00:00+03:00"
        let date = StringToDateFormatters.rfc3339.toDate(inputString)!
        let expectedTimeInterval = TimeInterval(1_627_570_800.0)
        let receivedTimeInterval = date.timeIntervalSince1970

        XCTAssertEqual(expectedTimeInterval, receivedTimeInterval)
    }

    func test_rfc3339_string_with_negative_time_zone() {
        let inputString = "2021-07-29T10:00:00-05:00"
        let date = StringToDateFormatters.rfc3339.toDate(inputString)!
        let expectedTimeInterval = TimeInterval(1_627_570_800.0)
        let receivedTimeInterval = date.timeIntervalSince1970

        XCTAssertEqual(expectedTimeInterval, receivedTimeInterval)
    }

    func test_rfc3339_string_with_z_time_zone() {
        let inputString = "2006-01-02T15:04:05Z07:00"
        let date = StringToDateFormatters.rfc3339.toDate(inputString)!
        let expectedTimeInterval = TimeInterval(1_136_214_245.0)
        let receivedTimeInterval = date.timeIntervalSince1970

        XCTAssertEqual(expectedTimeInterval, receivedTimeInterval)
    }

    func test_rfc3339_string_with_nano_seconds() {
        let inputString = "2006-01-02T15:04:05.999999999Z07:00"
        let date = StringToDateFormatters.rfc3339.toDate(inputString)!
        let expectedTimeInterval = TimeInterval(1_136_214_246.0)
        let receivedTimeInterval = date.timeIntervalSince1970

        XCTAssertEqual(expectedTimeInterval, receivedTimeInterval)
    }
}
