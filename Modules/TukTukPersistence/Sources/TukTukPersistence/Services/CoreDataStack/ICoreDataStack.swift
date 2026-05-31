//
//  ICoreDataStack.swift
//  TukTuk
//
//  Copyright © 2024 Ozon. All rights reserved.
//

import CoreData
import Foundation

// MARK: - ICoreDataStack

protocol ICoreDataStack {
    func newCRUDContext() -> NSManagedObjectContext
    func wipe() throws
}
