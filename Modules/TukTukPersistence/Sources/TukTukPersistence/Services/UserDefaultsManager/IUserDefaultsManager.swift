//
//  IUserDefaultsManager.swift
//  TukTuk
//
//  Copyright © 2024 Ozon. All rights reserved.
//

// MARK: - IUserDefaultsManager

public protocol IUserDefaultsManager {
    func get<T: Codable>(_ type: T.Type, key: UserDefaultsKeys) throws -> T?
    func save<T: Codable>(_ object: T, key: UserDefaultsKeys) throws
    func delete(key: UserDefaultsKeys)
}
