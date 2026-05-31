//
//  UserDefaultsManager.swift
//  TukTuk
//
//  Copyright © 2024 Ozon. All rights reserved.
//

import Foundation
import TukTukUtils

// MARK: - UserDefaultsManager

final class UserDefaultsManager: IUserDefaultsManager {
    // MARK: - Properties

    private let userDefaults: UserDefaults

    // MARK: - Init

    init(userDefaults: UserDefaults) {
        self.userDefaults = userDefaults
    }

    // MARK: - Functions

    func get<T: Codable>(_ type: T.Type, key: UserDefaultsKeys) throws -> T? {
        let decoder = JSONDecoder()

        guard let savedObject = userDefaults.object(forKey: key.rawValue) as? Data else {
            return nil
        }

        do {
            let loadedObject = try decoder.decode(T.self, from: savedObject)
            return loadedObject
        } catch {
            throw BError.map()
        }
    }

    func save(_ object: some Codable, key: UserDefaultsKeys) throws {
        let encoder = JSONEncoder()

        do {
            let encoded = try encoder.encode(object)
            userDefaults.set(encoded, forKey: key.rawValue)
        } catch {
            throw BError.map()
        }
    }

    func delete(key: UserDefaultsKeys) {
        userDefaults.removeObject(forKey: key.rawValue)
    }
}
