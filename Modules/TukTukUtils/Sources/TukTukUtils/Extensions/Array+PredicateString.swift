//
//  Array+PredicateString.swift
//  TukTuk
//
//  Copyright © 2024 Ozon. All rights reserved.
//

import Foundation

public extension Array {
    var toPredicateString: String {
        "," + map { "\($0)" }.joined(separator: ",") + ","
    }
}
