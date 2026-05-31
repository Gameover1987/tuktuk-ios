//
//  TukTukMainContainer.swift
//  TukTuk
//
//  Copyright © 2024 Ozon. All rights reserved.
//

import Foundation
import NeedleFoundation
import TukTukPersistence

// MARK: - ITukTukMainContainer

public protocol ITukTukMainContainer {
    func makeMainView() -> StartupView
}

// MARK: - TukTukMainContainer

public final class TukTukMainContainer: BootstrapComponent {
    var persistenceContainer: IPersistenceContainer {
        shared { PersistenceContainer(parent: self) }
    }

    private var startupAssembly: IStartupAssembly {
        shared { StartupAssembly(parent: self) }
    }
}

// MARK: - ITukTukMainContainer

extension TukTukMainContainer: ITukTukMainContainer {
    public func makeMainView() -> StartupView {
        startupAssembly.makeMainView()
    }
}
