//
//  String+Extension.swift
//  TukTuk
//
//  Copyright © 2024 Ozon. All rights reserved.
//

import Foundation

public extension String {
    var toInt: Int? {
        Int(self)
    }

    var toDouble: Double? {
        Double(self)
    }

    var isNotEmpty: Bool {
        !isEmpty
    }

    var isOnlySpaces: Bool {
        string.trimmingCharacters(in: .whitespaces).isEmpty
    }

    var isNotOnlySpaces: Bool {
        !isOnlySpaces
    }

    var wrapForPredicate: String {
        [",", self, ","].joined()
    }

    var toIntArray: [Int] {
        split(separator: ",").compactMap { Int($0) }
    }

    var toStringArray: [String] {
        split(separator: ",").compactMap { String($0) }
    }
}

public extension String? {
    var toInt: Int? {
        guard let self else { return nil }

        return Int(self)
    }
}
