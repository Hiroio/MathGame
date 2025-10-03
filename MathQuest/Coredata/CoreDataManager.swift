//
//  CoreDataManager.swift
//  MathQuest
//
//  Created by Vladuslav on 11.05.2025.
//

import Foundation
import CoreData

class CoreDataManager {
    static let shared = CoreDataManager()

    let container: NSPersistentContainer

    init() {
        container = NSPersistentContainer(name: "ProfileDataModel") // ← назва твого .xcdatamodeld файлу
        container.loadPersistentStores { desc, error in
            if let error = error {
                fatalError("Помилка при завантаженні Core Data: \(error)")
            }
        }
    }

    var context: NSManagedObjectContext {
        return container.viewContext
    }
    
    func save() {
        if context.hasChanges {
            do {
                try context.save()
            } catch {
                print("❌ Помилка збереження: \(error)")
            }
        }
    }
}
