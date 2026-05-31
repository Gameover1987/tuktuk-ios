//
//  PersistenceContainer.swift
//  TukTuk
//
//  Copyright © 2024 Ozon. All rights reserved.
//

import Foundation
import NeedleFoundation

// MARK: - PersistenceContainerDependency

public protocol PersistenceContainerDependency: Dependency {
    // var coreContainer: ICoreContainer { get }
    var userDefaults: UserDefaults { get }
}

// MARK: - PersistenceContainer

public final class PersistenceContainer: Component<PersistenceContainerDependency> {
    private var _coreDataManager: ICoreDataManager {
        shared { CoreDataManager(stack: _coreDataStack) }
    }

    private var _coreDataStack: ICoreDataStack {
        shared { CoreDataStack() }
    }

    private var _userDefaultsManager: UserDefaultsManager {
        shared { UserDefaultsManager(userDefaults: dependency.userDefaults) }
    }
}

// MARK: - IPersistenceContainer

extension PersistenceContainer: IPersistenceContainer {
    public var userDefaultsManager: IUserDefaultsManager {
        _userDefaultsManager
    }

    public var coreDataManager: ICoreDataManager {
        _coreDataManager
    }
}
