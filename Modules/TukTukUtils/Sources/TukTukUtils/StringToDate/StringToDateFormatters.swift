//
//  StringToDateFormatters.swift
//  TukTuk
//
//  Copyright © 2024 Ozon. All rights reserved.
//

import Foundation

// MARK: - StringToDateFormatters

public enum StringToDateFormatters {
    public static let rfc3339: IStringToDateFormatter = RFC3339Formatter()
}
