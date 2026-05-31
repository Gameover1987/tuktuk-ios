//
//  TukTukApp.swift
//  TukTuk
//
//  Copyright © 2024 Ozon. All rights reserved.
//

import NeedleFoundation
import SwiftUI
import TukTukMain

// MARK: - TukTukApp

@main
struct TukTukApp: App {
    // MARK: - Properties

    private let rootContainer: RootContainer

    @State private var isDebugPanelPresented = false

    // MARK: - Computed Properties

    // MARK: - Body

    var body: some Scene {
        WindowGroup {
            rootContainer.makeInitialView()
        }
    }

    // MARK: - Init

    init() {
        registerProviderFactories()

        rootContainer = RootContainer()
    }
}
