//
//  CodableEnum.swift
//  TukTuk
//
//  Copyright © 2024 Ozon. All rights reserved.
//

import Foundation

// MARK: - CodableEnum

/// Позволяет enum'у парсить строки без учета регистра.
/// - Warning: RawValue, если он есть, должен быть lowercased
///
/// Пример использования при декодировании:
///
/// ```
/// struct SomeStruct: Decodable {
///     let someEnum: SomeEnum?
///
///     enum CodingKeys: CodingKey {
///         case someEnum
///     }
///
///     init(from decoder: any Decoder) throws {
///         let container = try decoder.container(keyedBy: CodingKeys.self)
/// ------> self.someEnum = SomeEnum.decodeIfPresent(from: try container.superDecoder(forKey: .someEnum))
///     }
/// }
/// ```
public protocol CodableEnum: Codable, RawRepresentable where RawValue == String {}

public extension CodableEnum {
    static func decodeIfPresent(from decoder: Decoder) -> Self? {
        let container = try? decoder.singleValueContainer()
        let rawValue = try? container?.decode(String.self)

        guard let rawValue else { return nil }

        if let value = Self(rawValue: rawValue.lowercased()) {
            return value
        } else {
            return nil
        }
    }
}
