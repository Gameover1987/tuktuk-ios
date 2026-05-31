//
//  SerialTaskQueue.swift
//  TukTuk
//
//  Copyright © 2024 Ozon. All rights reserved.
//

import Foundation

// MARK: - SerialTaskQueue

public actor SerialTaskQueue {
    // MARK: - Properties

    private var currentTask: Task<Void, Never>?

    // MARK: - Init

    public init() {}

    // MARK: - Functions

    public func addTask(_ task: @escaping () async -> Void) async {
        let previousTask = currentTask

        currentTask = Task {
            // Ждем завершения предыдущей задачи
            await previousTask?.value
            // Выполняем текущую
            await task()
        }

        await currentTask?.value
    }
}
