//
//  UIAppDelegate.swift
//  TukTuk
//
//  Copyright © 2024 Ozon. All rights reserved.
//

// import BusDriverCore
// import DBDebugToolkit
import UIKit

// MARK: - UIAppDelegate

final class UIAppDelegate: NSObject {}

// MARK: - UIApplicationDelegate

extension UIAppDelegate: UIApplicationDelegate {
    func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]? = nil
    ) -> Bool {
        configureDebug()
        return true
    }
}

extension UIAppDelegate {
    @MainActor
    func configureDebug() {
        // DBDebugToolkit.setup(with: [DebugManualTrigger.shared])
    }
}
