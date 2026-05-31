//
//  NSNumber+Extension.swift
//  TukTuk
//
//  Copyright © 2024 Ozon. All rights reserved.
//

import Foundation

public extension NSNumber? {
    var toInt: Int? {
        guard let value = self else {
            return nil
        }

        return Int(truncating: value)
    }
}

public extension Int? {
    var toNSNumber: NSNumber? {
        guard let value = self else {
            return nil
        }

        return NSNumber(value: value)
    }
}
