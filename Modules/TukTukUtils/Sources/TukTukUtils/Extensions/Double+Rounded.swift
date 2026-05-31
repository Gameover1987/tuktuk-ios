//
//  Double+Rounded.swift
//  TukTuk
//
//  Copyright © 2024 Ozon. All rights reserved.
//

import Foundation

public extension Double {
    /// Округляет Double до заданного количества знаков после запятой
    func rounded(toPlaces places: Int) -> Double {
        let divisor = pow(10.0, Double(places))

        return (self * divisor).rounded() / divisor
    }
}
