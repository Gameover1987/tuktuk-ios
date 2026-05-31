//
//  ICoreDataManager.swift
//  TukTuk
//
//  Copyright © 2024 Ozon. All rights reserved.
//

import CoreData
import Foundation

// MARK: - ICoreDataManager

public protocol ICoreDataManager {
    func saveChanges(_ context: NSManagedObjectContext) throws
    func newContext() -> NSManagedObjectContext

    func fetchMany<Entity: NSManagedObject>(
        entity: Entity.Type,
        context: NSManagedObjectContext,
        predicate: NSPredicate?,
        fetchLimit: Int?,
        sortDescriptors: [NSSortDescriptor]?
    ) throws -> [Entity]

    func fetchOne<Entity: NSManagedObject>(
        entity: Entity.Type,
        context: NSManagedObjectContext,
        predicate: NSPredicate
    ) throws -> Entity?

    func delete(
        entity: NSManagedObject.Type,
        context: NSManagedObjectContext,
        predicate: NSPredicate?
    ) throws
}

public extension ICoreDataManager {
    func fetchMany<Entity: NSManagedObject>(
        entity: Entity.Type,
        context: NSManagedObjectContext,
        predicate: NSPredicate? = nil,
        fetchLimit: Int? = nil,
        sortDescriptors: [NSSortDescriptor]? = nil
    ) throws -> [Entity] {
        try fetchMany(
            entity: entity,
            context: context,
            predicate: predicate,
            fetchLimit: fetchLimit,
            sortDescriptors: sortDescriptors
        )
    }
}
