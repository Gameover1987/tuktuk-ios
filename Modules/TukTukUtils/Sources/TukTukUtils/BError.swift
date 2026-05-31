//
//  BError.swift
//  TukTuk
//
//  Copyright © 2024 Ozon. All rights reserved.
//

import Foundation

// MARK: - BError

/// Универсальная ошибка, которая показывает место в коде, где была вызвана
public enum BError: Error {
    case map(
        line: Int = #line,
        function: String = #function,
        file: String = #fileID
    )

    case fieldsValidation(
        line: Int = #line,
        function: String = #function,
        file: String = #fileID,
        fields: [String: Any?]
    )
}
