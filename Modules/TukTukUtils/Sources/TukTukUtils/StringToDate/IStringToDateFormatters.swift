//
//  IStringToDateFormatters.swift
//  TukTuk
//
//  Copyright © 2024 Ozon. All rights reserved.
//

import Foundation

// MARK: - IStringToDateFormatter

public protocol IStringToDateFormatter {
    func toDate(_ string: String?) -> Date?
}
