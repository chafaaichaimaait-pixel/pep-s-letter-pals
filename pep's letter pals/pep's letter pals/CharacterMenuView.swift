//
//  CharacterMenuView.swift
//  pep's letter pals
//
//  Second screen after landing: kids choose Bear, Fox or Bunny.
//

import SwiftUI

enum LetterMode {
    case lowercase
    case uppercase
}

struct CharacterMenuView: View {
    var body: some View {
        NavigationStack {
            ZStack {
                LinearGradient(
                    colors: [
                        Color(red: 0.84, green: 0.93, blue: 1.0),
                        Color(red: 0.90, green: 0.98, blue: 1.0)
                    ],
                    startPoint: .top,
                    endPoint: .bottom
                )
                .ignoresSafeArea()

                VStack(spacing: 32) {
                    Text("Choose your letter pal")
                        .font(.title.bold())
                        .multilineTextAlignment(.center)
                        .foregroundStyle(.black.opacity(0.8))
                        .padding(.top, 24)

                    VStack(spacing: 20) {
                        NavigationLink {
                            LetterHiveView(mode: .lowercase, title: "Bear teaches lowercase")
                        } label: {
                            CharacterButton(
                                title: "Bear teaches lowercase",
                                subtitle: "Learn a–z in cursive",
                                background: Color(red: 0.98, green: 0.90, blue: 0.75),
                                icon: AnyView(BearIcon())
                            )
                        }

                        NavigationLink {
                            LetterHiveView(mode: .uppercase, title: "Fox teaches uppercase")
                        } label: {
                            CharacterButton(
                                title: "Fox teaches uppercase",
                                subtitle: "Learn A–Z in cursive",
                                background: Color(red: 0.99, green: 0.86, blue: 0.82),
                                icon: AnyView(FoxIcon())
                            )
                        }

                        NavigationLink {
                            PracticeView()
                        } label: {
                            CharacterButton(
                                title: "Bunny – you practice",
                                subtitle: "Trace letters and words",
                                background: Color(red: 0.90, green: 0.96, blue: 0.86),
                                icon: AnyView(BunnyIcon())
                            )
                        }
                    }
                    .padding(.horizontal, 24)

                    Spacer()
                }
            }
            .navigationTitle("Pepe's Letter Pals")
            .toolbar {
                NavigationLink {
                    TipsView()
                } label: {
                    Label("Tips", systemImage: "lightbulb")
                }
            }
        }
    }
}

private struct CharacterButton: View {
    let title: String
    let subtitle: String
    let background: Color
    let icon: AnyView

    var body: some View {
        HStack(spacing: 16) {
            icon
                .frame(width: 70, height: 70)

            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.headline)
                Text(subtitle)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }

            Spacer()
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 24)
                .fill(background)
                .shadow(color: .black.opacity(0.08), radius: 6, x: 0, y: 4)
        )
    }
}

private struct BearIcon: View {
    var body: some View {
        BearMascotView()
            .scaleEffect(0.55)
    }
}

private struct FoxIcon: View {
    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 24)
                .fill(Color.white.opacity(0.9))

            // Use custom fox logo from Assets.xcassets (add an image named "fox_logo").
            Image("fox_logo")
                .resizable()
                .scaledToFit()
                .padding(8)
        }
    }
}

private struct BunnyIcon: View {
    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 24)
                .fill(Color(red: 0.93, green: 0.84, blue: 0.98))

            VStack(spacing: 4) {
                HStack(spacing: 14) {
                    Capsule()
                        .fill(Color.white)
                        .frame(width: 14, height: 32)
                    Capsule()
                        .fill(Color.white)
                        .frame(width: 14, height: 32)
                }

                Circle()
                    .fill(Color.white)
                    .frame(width: 36, height: 36)
                    .overlay(
                        HStack(spacing: 10) {
                            Circle().fill(Color.black).frame(width: 6, height: 6)
                            Circle().fill(Color.black).frame(width: 6, height: 6)
                        }
                    )
            }
            .padding(10)
        }
    }
}

private struct Triangle: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        path.move(to: CGPoint(x: rect.midX, y: rect.minY))
        path.addLine(to: CGPoint(x: rect.maxX, y: rect.maxY))
        path.addLine(to: CGPoint(x: rect.minX, y: rect.maxY))
        path.closeSubpath()
        return path
    }
}


