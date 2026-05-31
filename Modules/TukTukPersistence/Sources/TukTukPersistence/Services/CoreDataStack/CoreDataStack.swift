//
//  CoreDataStack.swift
//  TukTuk
//
//  Copyright © 2024 Ozon. All rights reserved.
//

import CoreData

// MARK: - CoreDataStack

final class CoreDataStack: ICoreDataStack {
    // MARK: - Properties

    private let persistentContainer: NSPersistentContainer
    private var backgroundContext: NSManagedObjectContext?

    // MARK: - Init

    public init() {
        let containerName = "TukTuk"
        let containerURL = Bundle.persistence.url(forResource: containerName, withExtension: "momd")

        guard let containerURL,
              let model = NSManagedObjectModel(contentsOf: containerURL) else {
            // Log.error(BError.map())
            fatalError("NSManagedObjectModel failed to load. URL: \(containerURL?.absoluteString ?? "-")")
        }

        persistentContainer = NSPersistentContainer(name: "TukTuk", managedObjectModel: model)
        setupPersisstentStores()
    }

    // MARK: - Functions

    public func wipe() throws {
        try clearDatabase(in: persistentContainer)

        setupPersisstentStores()
    }

    func newCRUDContext() -> NSManagedObjectContext {
        let childContext = NSManagedObjectContext(concurrencyType: .privateQueueConcurrencyType)
        childContext.parent = backgroundContext
        childContext.mergePolicy = NSMergeByPropertyObjectTrumpMergePolicy
        childContext.automaticallyMergesChangesFromParent = true

        return childContext
    }

    private func setupPersisstentStores() {
        persistentContainer.loadPersistentStores { _, error in
            if let loadError = error {
                do {
                    try self.clearDatabase(in: self.persistentContainer)
                } catch {
//                    Log.error(error)
//                    Log.error(loadError)
                    fatalError("Core Data store failed to load")
                }
            }

            let context = self.persistentContainer.newBackgroundContext()
            context.automaticallyMergesChangesFromParent = true
            context.mergePolicy = NSMergeByPropertyObjectTrumpMergePolicy
            self.backgroundContext = context
        }
    }
}

private extension CoreDataStack {
    func clearDatabase(in container: NSPersistentContainer) throws {
        guard let url = container.persistentStoreDescriptions.first?.url else { return }

        let persistentStoreCoordinator = container.persistentStoreCoordinator

        try persistentStoreCoordinator.destroyPersistentStore(at: url, ofType: NSSQLiteStoreType, options: nil)
        try persistentStoreCoordinator.addPersistentStore(
            ofType: NSSQLiteStoreType,
            configurationName: nil,
            at: url,
            options: nil
        )
    }
}
