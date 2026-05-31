//
//  NSSet+ToArray.swift
//  TukTuk
//
//  Copyright © 2024 Ozon. All rights reserved.
//

import Foundation

public extension NSSet {
    func toArray<T>(_ type: T.Type) -> [T] {
        compactMap { $0 as? T }
    }
}
