//
//  ContentView.swift
//  pep's letter pals
//
//  Created by Monika Suresh Ilamkar on 15/12/25.
//

import SwiftUI

/// Root view: tab-based navigation between tutorials, practice, and tips.
struct ContentView: View {
    var body: some View {
        TabView {
            TutorialsView()
                .tabItem {
                    Label("Tutorials", systemImage: "book.closed")
                }

            PracticeView()
                .tabItem {
                    Label("Practice", systemImage: "pencil.and.outline")
                }

            TipsView()
                .tabItem {
                    Label("Tips", systemImage: "lightbulb")
                }
        }
    }
}

#Preview {
    ContentView()
}
