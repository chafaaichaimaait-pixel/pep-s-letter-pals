//
//  pep_s_letter_palsApp.swift
//  pep's letter pals
//
//  Created by Monika Suresh Ilamkar on 15/12/25.
//

import SwiftUI
import SwiftData

@main
struct pep_s_letter_palsApp: App {
    var sharedModelContainer: ModelContainer = {
        let schema = Schema([
            Item.self,
        ])
        let modelConfiguration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false)

        do {
            return try ModelContainer(for: schema, configurations: [modelConfiguration])
        } catch {
            fatalError("Could not create ModelContainer: \(error)")
        }
    }()

    var body: some Scene {
        WindowGroup {
            RootView()
        }
        .modelContainer(sharedModelContainer)
    }
}
