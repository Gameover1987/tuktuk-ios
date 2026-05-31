//
//  Calendar+Extensions.swift
//  TukTuk
//
//  Copyright © 2024 Ozon. All rights reserved.
//

import Foundation

// При добавлении новых методов, обязательно добавить тесты в DateFormatterTests
public extension Calendar {
    /// Начало переданного дня
    /// - Parameter date: Дата, начало которой нужно получить. Default: .now
    /// - Returns: Переданная дата, со временем 00:00:00
    func startOfDay(_ date: Date = .now) -> Date {
        startOfDay(for: date)
    }

    /// Конец переданного дня
    /// - Parameter date: Дата, конец которой нужно получить. Default: .now
    /// - Returns: Переданная дата, со временем 23:59:59
    func endOfDay(_ date: Date = .now) -> Date {
        self.date(bySettingHour: 23, minute: 59, second: 59, of: date) ?? date
    }

    /// Начало месяца от переданной даты
    /// - Parameter date: Дата, от которой будет рассчитываться начало месяца. Default: .now
    /// - Returns: Первый день переданного месяца, со временем 00:00:00
    func startOfMonth(_ date: Date = .now) -> Date {
        let components = dateComponents([.month, .year], from: date)

        return self.date(
            from: .init(
                year: components.year,
                month: components.month,
                day: components.day
            )
        ) ?? date
    }

    /// Прибавляет 'n' дней к переданной дате, и возвращает начало n-го дня. По умолчанию возвращает 'завтра'
    /// - Parameters:
    ///   - date: Дата, от которой идет отсчет. Dafult: .now
    ///   - n: Количество дней, которое нужно прибавить к переданной дате. Default: 1
    func dayAfter(_ date: Date = .now, n: Int = 1) -> Date {
        let startOfDate = startOfDay(date)
        return self.date(byAdding: .day, value: n, to: startOfDate) ?? date
    }

    /// Прибавляет 'n' месяцев к переданной дате, и возвращает начало переданного дня n-го месяца. По умолчанию возвращает
    /// следующий месяц
    /// - Parameters:
    ///   - date: Дата, от которой идет отсчет. Dafult: .now
    ///   - n: Количество месяцев, которое нужно прибавить к переданной дате. Default: 1
    func monthAfter(_ date: Date = .now, n: Int = 1) -> Date {
        let startOfDate = startOfDay(date)
        return self.date(byAdding: .month, value: n, to: startOfDate) ?? date
    }

    /// Отнимает 'n' дней от переданной даты, и возвращает начало n-го дня. По умолчанию возвращает 'вчера'
    /// - Parameters:
    ///   - date: Дата, от которой идет отсчет. Dafult: .now
    ///   - n: Количество дней, которое нужно отнять от переданной даты. Default: 1
    func dayBefore(_ date: Date = .now, n: Int = 1) -> Date {
        self.date(byAdding: .day, value: -n, to: startOfDay(date)) ?? date
    }

    /// Отнимает 'n' месяцев от переданной даты, и возвращает начало переданного дня n-го месяца. По умолчанию возвращает
    /// предыдущий месяц
    /// - Parameters:
    ///   - date: Дата, от которой идет отсчет. Dafult: .now
    ///   - n: Количество месяцев, которое нужно отнять от переданной даты. Default: 1
    func monthBefore(_ date: Date = .now, n: Int = 1) -> Date {
        let startOfDay = startOfDay(date)
        return self.date(byAdding: .month, value: -n, to: startOfDay) ?? date
    }

    /// Отнимает 'n' лет от переданной даты, и возвращает начало переданного дня n-го года. По умолчанию возвращает
    /// предыдущий год
    /// - Parameters:
    ///   - date: Дата, от которой идет отсчет. Dafult: .now
    ///   - n: Количество лет, которое нужно отнять от переданной даты. Default: 1
    func yearBefore(_ date: Date = .now, n: Int = 1) -> Date {
        let startOfDay = startOfDay(date)
        return self.date(byAdding: .year, value: -n, to: startOfDay) ?? date
    }

    /// Формирует Date из переданных данных
    func date(year: Int, month: Int, day: Int) -> Date? {
        var dateComponents = DateComponents()
        dateComponents.year = year
        dateComponents.month = month
        dateComponents.day = day
        return date(from: dateComponents)
    }

    /// Сравнивает года двух переданных дат
    func isSimilarYear(_ firstDate: Date, _ secondDate: Date) -> Bool {
        let firstYear = dateComponents([.year], from: firstDate).year
        let secondYear = dateComponents([.year], from: secondDate).year

        return firstYear == secondYear
    }
}
