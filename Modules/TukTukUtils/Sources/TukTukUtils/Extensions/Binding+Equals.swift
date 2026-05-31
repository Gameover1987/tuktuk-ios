//
//  Binding+Equals.swift
//  TukTuk
//
//  Copyright © 2024 Ozon. All rights reserved.
//

import SwiftUI

// MARK: - Binding + Equatable

public extension Binding where Value: Equatable {
    func equals(_ value: Value) -> Binding<Bool> {
        Binding<Bool>(
            get: { self.wrappedValue == value },
            set: { newValue in
                if newValue {
                    self.wrappedValue = value
                }
            }
        )
    }
}
