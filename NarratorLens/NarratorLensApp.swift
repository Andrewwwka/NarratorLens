//
//  NarratorLensApp.swift
//  NarratorLens
//
//  Created by Andrew Althoff on 10/18/25.
//

import SwiftUI
import CoreData

@main
struct NarratorLensApp: App {
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
        }
    }
}
