//
//  StartupAssembly.swift
//  TukTuk
//
//  Copyright © 2024 Ozon. All rights reserved.
//

import NeedleFoundation
import TukTukPersistence

// MARK: - StartupAssemblyDependency

public protocol StartupAssemblyDependency: Dependency {
    var persistenceContainer: IPersistenceContainer { get }
}

// MARK: - IStartupAssembly

public protocol IStartupAssembly {
    func makeMainView() -> StartupView
}

// MARK: - StartupAssembly

public final class StartupAssembly: Component<StartupAssemblyDependency>, IStartupAssembly {
    public func makeMainView() -> StartupView {
        StartupView()
    }
}
