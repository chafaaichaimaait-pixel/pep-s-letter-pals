//
//  MascotView.swift
//  pep's letter pals
//
//  Simple, playful cartoon mascot to make the UI more kid-friendly.
//

import SwiftUI

struct MascotView: View {
    var body: some View {
        ZStack {
            // Body
            RoundedRectangle(cornerRadius: 24)
                .fill(AppTheme.pastelBlue)
                .frame(width: 80, height: 70)
                .shadow(color: .black.opacity(0.1), radius: 6, x: 0, y: 4)

            // Face
            VStack(spacing: 4) {
                HStack(spacing: 16) {
                    Circle()
                        .fill(Color.white)
                        .frame(width: 12, height: 12)
                        .overlay(
                            Circle()
                                .fill(Color.black)
                                .frame(width: 6, height: 6)
                                .offset(x: 1, y: 1),
                            alignment: .center
                        )

                    Circle()
                        .fill(Color.white)
                        .frame(width: 12, height: 12)
                        .overlay(
                            Circle()
                                .fill(Color.black)
                                .frame(width: 6, height: 6)
                                .offset(x: -1, y: 1),
                            alignment: .center
                        )
                }

                RoundedRectangle(cornerRadius: 10)
                    .fill(Color.white)
                    .frame(width: 28, height: 10)
                    .overlay(
                        RoundedRectangle(cornerRadius: 10)
                            .stroke(Color.black.opacity(0.2), lineWidth: 1)
                    )
            }

            // Little pen-like ear
            Capsule()
                .fill(Color.white)
                .frame(width: 12, height: 32)
                .rotationEffect(.degrees(-30))
                .offset(x: 26, y: -32)
        }
        .accessibilityLabel("Friendly writing buddy")
    }
}

#Preview {
    MascotView()
        .padding()
        .background(AppTheme.pastelBlueBackground)
}


