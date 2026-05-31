//
//  RootContainer.swift
//  TukTuk
//
//  Copyright © 2024 Ozon. All rights reserved.
//

import NeedleFoundation
import SwiftUI
import TukTukMain

// MARK: - RootContainer

@MainActor
final class RootContainer: BootstrapComponent {
    // MARK: - Computed Properties

    // MARK: - Tuk Tuk Configuration

    private var tukTukMainContainer: ITukTukMainContainer {
        shared { TukTukMainContainer() }
    }

    private var miniAppAssembly: MiniAppAssembly {
        shared { MiniAppAssembly(mainContainer: tukTukMainContainer) }
    }

    // MARK: - Content

    func makeInitialView() -> some View {
        tukTukMainContainer.makeMainView()
    }
}
