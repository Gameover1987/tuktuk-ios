//
//  Bundle+Utils.swift
//  TukTuk
//
//  Copyright © 2024 Ozon. All rights reserved.
//

import Foundation

public extension Bundle {
    @inlinable var tukTukVersionName: String {
        object(forInfoDictionaryKey: "CFBundleShortVersionString") as? String ?? .bDefaultValue
    }

    @inlinable var tukTukVersionCode: String {
        object(forInfoDictionaryKey: "CFBundleVersion") as? String ?? .bDefaultValue
    }

    @inlinable var configurationName: String? {
        object(forInfoDictionaryKey: "Configuration") as? String
    }

    @inlinable var tukTukFullVersion: String {
        "\(tukTukVersionName)(\(tukTukVersionCode))"
    }
}
