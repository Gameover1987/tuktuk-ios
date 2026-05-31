//
//  Collection+Empty.swift
//  TukTuk
//
//  Copyright © 2024 Ozon. All rights reserved.
//

import Foundation

public extension Collection {
    var isNotEmpty: Bool { !isEmpty }
}

public extension Collection {
    var nilIfEmpty: Self? { isEmpty ? nil : self }
}
