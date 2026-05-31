//
//  IPersistenceContainer.swift
//  TukTuk
//
//  Copyright © 2024 Ozon. All rights reserved.
//

import Foundation

// MARK: - IPersistenceContainer

public protocol IPersistenceContainer {
    var coreDataManager: ICoreDataManager { get }
    var userDefaultsManager: IUserDefaultsManager { get }
}
