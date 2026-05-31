//
//  LosslessStringConvertible+String.swift
//  TukTuk
//
//  Copyright © 2024 Ozon. All rights reserved.
//

import Foundation

public extension LosslessStringConvertible {
    var string: String { .init(self) }
}
