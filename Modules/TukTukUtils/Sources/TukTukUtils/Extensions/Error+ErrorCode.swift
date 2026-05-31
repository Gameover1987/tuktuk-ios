//
//  Error+ErrorCode.swift
//  TukTuk
//
//  Copyright © 2024 Ozon. All rights reserved.
//

import Foundation

public extension Error {
    @inlinable var errorCode: Int {
        (self as NSError).code
    }

    @inlinable var underlying: Error? {
        (self as NSError).userInfo[NSUnderlyingErrorKey] as? Error
    }
}

public extension NSError {
    convenience init(domain: String, code: Int = 0, _ localizedDescription: String) {
        let userInfo = [NSLocalizedDescriptionKey: localizedDescription]

        self.init(domain: domain, code: code, userInfo: userInfo)
    }
}
