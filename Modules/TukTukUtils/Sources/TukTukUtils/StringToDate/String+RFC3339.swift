//
//  String+RFC3339.swift
//  TukTuk
//
//  Copyright © 2024 Ozon. All rights reserved.
//

import Foundation

public extension String {
    func rfc3339toDate() -> Date? {
        StringToDateFormatters.rfc3339.toDate(self)
    }
}
