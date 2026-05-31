//
//  ExecuteWith.swift
//  TukTuk
//
//  Copyright © 2024 Ozon. All rights reserved.
//

import Foundation

/// Выполняет асинхронную операцию с задержкой
/// - Parameters:
///   - delay: Задержка в секундах
///   - action: Операция
public func executeWith(delay: TimeInterval, action: () async -> Void) async {
    try? await Task.sleep(nanoseconds: UInt64(delay * 1_000_000_000))
    await action()
}
