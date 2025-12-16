//
//  RootView.swift
//  pep's letter pals
//
//  Chooses between landing screen and main tab interface.
//

import SwiftUI

struct RootView: View {
    @State private var hasStarted = false

    var body: some View {
        Group {
            if hasStarted {
                CharacterMenuView()
            } else {
                LandingView {
                    withAnimation(.easeInOut) {
                        hasStarted = true
                    }
                }
            }
        }
    }
}

#Preview {
    RootView()
}


