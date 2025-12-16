//
//  LandingView.swift
//  pep's letter pals
//
//  Kid-friendly first screen inspired by the Pepe's Letter Pals mockup.
//

import SwiftUI

struct LandingView: View {
    let onStart: () -> Void
    @State private var isButtonBouncing = false

    var body: some View {
        ZStack {
            // Soft sky gradient
            LinearGradient(
                colors: [
                    Color(red: 0.87, green: 0.95, blue: 1.0),
                    Color(red: 0.92, green: 0.98, blue: 0.96)
                ],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()

            // Clouds and hills
            VStack {
                HStack {
                    cloud()
                        .offset(x: -40, y: -20)
                    Spacer()
                    cloud()
                        .offset(x: 20, y: 10)
                }
                .padding(.horizontal, 40)

                Spacer()

                ZStack(alignment: .bottom) {
                    RoundedRectangle(cornerRadius: 40)
                        .fill(Color(red: 0.80, green: 0.94, blue: 0.78))
                        .frame(height: 130)
                        .offset(y: 30)
                        .opacity(0.6)

                    RoundedRectangle(cornerRadius: 40)
                        .fill(Color(red: 0.88, green: 0.98, blue: 0.82))
                        .frame(height: 110)
                }
                .ignoresSafeArea(edges: .bottom)
            }

            // Main content
            VStack(spacing: 32) {
                Spacer()

                Text("PEPE'S LETTER PALS")
                    .font(.system(size: 32, weight: .heavy, design: .rounded))
                    .kerning(2)
                    .foregroundStyle(Color.black.opacity(0.8))

                Button(action: onStart) {
                    Text("START")
                        .font(.system(size: 22, weight: .heavy, design: .rounded))
                        .padding(.horizontal, 60)
                        .padding(.vertical, 16)
                        .background(
                            Capsule()
                                .fill(Color(red: 0.70, green: 0.84, blue: 0.26))
                        )
                        .foregroundStyle(Color.white)
                }
                .scaleEffect(isButtonBouncing ? 1.05 : 0.97)
                .animation(
                    .easeInOut(duration: 1.2)
                        .repeatForever(autoreverses: true),
                    value: isButtonBouncing
                )

                Spacer()
                    .frame(height: 40)
            }

            // Bear-style mascot on the right
            VStack {
                Spacer()
                HStack {
                    Spacer()
                    BearMascotView()
                        .frame(width: 180, height: 200)
                        .offset(x: 10, y: 10)
                }
            }
            .padding(.trailing, 8)
        }
        .onAppear {
            isButtonBouncing = true
        }
    }

    private func cloud() -> some View {
        RoundedRectangle(cornerRadius: 30)
            .fill(Color.white.opacity(0.9))
            .frame(width: 140, height: 70)
    }
}

/// Simple bear mascot inspired by the mockup.
struct BearMascotView: View {
    var body: some View {
        ZStack(alignment: .bottomTrailing) {
            // Body
            RoundedRectangle(cornerRadius: 40)
                .fill(Color(red: 0.82, green: 0.60, blue: 0.39))

            // Belly
            Circle()
                .fill(Color(red: 0.94, green: 0.82, blue: 0.68))
                .frame(width: 90, height: 90)
                .offset(y: -20)

            // Head
            VStack(spacing: 4) {
                ZStack {
                    RoundedRectangle(cornerRadius: 40)
                        .fill(Color(red: 0.82, green: 0.60, blue: 0.39))
                        .frame(width: 130, height: 110)

                    // Ears
                    HStack {
                        ear()
                        Spacer()
                        ear()
                    }
                    .offset(y: -40)

                    // Face
                    VStack(spacing: 4) {
                        HStack(spacing: 28) {
                            eye()
                            eye()
                        }
                        .offset(y: 4)

                        Circle()
                            .fill(Color(red: 0.94, green: 0.82, blue: 0.68))
                            .frame(width: 28, height: 24)
                    }
                }
            }
            .offset(y: 40)

            // Waving arm
            RoundedRectangle(cornerRadius: 20)
                .fill(Color(red: 0.82, green: 0.60, blue: 0.39))
                .frame(width: 40, height: 100)
                .rotationEffect(.degrees(-20))
                .offset(x: -8, y: 40)
        }
    }

    private func ear() -> some View {
        ZStack {
            Circle()
                .fill(Color(red: 0.82, green: 0.60, blue: 0.39))
                .frame(width: 40, height: 40)
            Circle()
                .fill(Color(red: 0.94, green: 0.82, blue: 0.68))
                .frame(width: 26, height: 26)
        }
        .offset(y: -8)
    }

    private func eye() -> some View {
        Circle()
            .fill(Color.black)
            .frame(width: 8, height: 8)
    }
}

#Preview {
    LandingView(onStart: {})
}


