//
//  MathQuestApp.swift
//  MathQuest
//
//  Created by Vladuslav on 29.04.2025.
//

import SwiftUI
import CoreData

@main
struct MathQuestApp: App {
    let coreDataManager = CoreDataManager.shared
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.managedObjectContext, coreDataManager.context)
        }
    }
}
