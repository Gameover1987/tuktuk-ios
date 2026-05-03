//
//  MiniAppAssembly.swift
//  TukTuk
//
//  Copyright © 2024 Ozon. All rights reserved.
//

import SwiftUI
import TukTukMain

// MARK: - MiniAppAssembly

struct MiniAppAssembly {
    // MARK: - Properties

    let mainContainer: ITukTukMainContainer

    // MARK: - Content

    func makeTukTukView() -> some View {
        mainContainer.makeMainView()
    }
}
