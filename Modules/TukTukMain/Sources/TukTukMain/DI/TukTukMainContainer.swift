//
//  TukTukMainContainer.swift
//  TukTuk
//
//  Copyright © 2024 Ozon. All rights reserved.
//

import Foundation

// MARK: - ITukTukMainContainer

public protocol ITukTukMainContainer {
    func makeMainView() -> StartupView
}

// MARK: - TukTukMainContainer

public final class TukTukMainContainer: ITukTukMainContainer {
    // MARK: - Init

    public init() {}

    // MARK: - Functions

    public func makeMainView() -> StartupView {
        StartupView()
    }
}
