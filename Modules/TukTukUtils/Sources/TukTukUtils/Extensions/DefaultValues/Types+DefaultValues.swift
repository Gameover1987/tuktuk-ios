//
//  Types+DefaultValues.swift
//  TukTuk
//
//  Copyright © 2024 Ozon. All rights reserved.
//

import Foundation

// MARK: - DefaultProviding

public protocol DefaultProviding: Equatable {
    static var bDefaultValue: Self { get }
    var isDefault: Bool { get }
}

public extension DefaultProviding {
    var isDefault: Bool {
        self == Self.bDefaultValue
    }

    var isNotDefault: Bool {
        !isDefault
    }
}

// MARK: - DefaultValueProtocol

public protocol DefaultValueProtocol: LosslessStringConvertible, Equatable {
    static var bDefaultValue: Self { get }
}

// MARK: - String + DefaultProviding

extension String: DefaultProviding {
    public static var bDefaultValue: Self { DefaultValues.string }
}

// MARK: - Int + DefaultProviding

extension Int: DefaultProviding {
    public static var bDefaultValue: Self { DefaultValues.int }
}

// MARK: - Float + DefaultProviding

extension Float: DefaultProviding {
    public static var bDefaultValue: Self { DefaultValues.float }
}

// MARK: - Bool + DefaultProviding

extension Bool: DefaultProviding {
    public static var bDefaultValue: Self { DefaultValues.bool }
}

// MARK: - Double + DefaultProviding

extension Double: DefaultProviding {
    public static var bDefaultValue: Self { DefaultValues.double }
}

// MARK: - CGFloat + DefaultProviding

extension CGFloat: DefaultProviding {
    public static var bDefaultValue: Self { DefaultValues.cgFloat }
}

// MARK: - Date + DefaultProviding

extension Date: DefaultProviding {
    public static var bDefaultValue: Self { DefaultValues.date }
}

// MARK: - Int64 + DefaultProviding

extension Int64: DefaultProviding {
    public static var bDefaultValue: Self { DefaultValues.int64 }
}

// MARK: - AttributedString + DefaultProviding

extension AttributedString: DefaultProviding {
    public static var bDefaultValue: Self { DefaultValues.attributedString }
}
