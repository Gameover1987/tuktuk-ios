//
//  Types+IsDefault.swift
//  TukTuk
//
//  Copyright © 2024 Ozon. All rights reserved.
//

import Foundation

public extension String {
    var isDefault: Bool { self == DefaultValues.string }
    var isNotDefault: Bool { !isDefault }
}

public extension Int {
    var isDefault: Bool { self == DefaultValues.int }
    var isNotDefault: Bool { !isDefault }
}

public extension Float {
    var isDefault: Bool { self == DefaultValues.float }
    var isNotDefault: Bool { !isDefault }
}

public extension Bool {
    var isDefault: Bool { self == DefaultValues.bool }
    var isNotDefault: Bool { !isDefault }
}

public extension Double {
    var isDefault: Bool { self == DefaultValues.double }
    var isNotDefault: Bool { !isDefault }
}

public extension CGFloat {
    var isDefault: Bool { self == DefaultValues.cgFloat }
    var isNotDefault: Bool { !isDefault }
}

public extension Date {
    var isDefault: Bool { self == DefaultValues.date }
    var isNotDefault: Bool { !isDefault }
}
