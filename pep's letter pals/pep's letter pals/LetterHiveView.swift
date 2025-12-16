//
//  LetterHiveView.swift
//  pep's letter pals
//
//  Honeycomb-style selector for choosing a letter to learn.
//

import SwiftUI

struct LetterHiveView: View {
    let mode: LetterMode
    let title: String

    private var letters: [String] {
        switch mode {
        case .lowercase:
            return (97...122).compactMap { UnicodeScalar($0).map { String(Character($0)) } }
        case .uppercase:
            return (65...90).compactMap { UnicodeScalar($0).map { String(Character($0)) } }
        }
    }

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [
                    Color(red: 1.0, green: 0.96, blue: 0.86),
                    Color(red: 1.0, green: 0.98, blue: 0.92)
                ],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()

            ScrollView {
                VStack(spacing: 24) {
                    Text(title)
                        .font(.title2.bold())
                        .multilineTextAlignment(.center)
                        .padding(.top, 12)

                    Text("Tap a letter in the hive to see how to write it step by step.")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal)

                    LazyVGrid(columns: [GridItem(.adaptive(minimum: 70), spacing: 16)], spacing: 16) {
                        ForEach(letters, id: \.self) { letter in
                            NavigationLink {
                                LetterTutorialDetailView(letter: letter)
                            } label: {
                                HoneyCell(letter: letter)
                            }
                        }
                    }
                    .padding(.horizontal, 20)

                    Spacer(minLength: 20)
                }
            }
        }
        .navigationBarTitleDisplayMode(.inline)
    }
}

private struct HoneyCell: View {
    let letter: String

    var body: some View {
        ZStack {
            Hexagon()
                .fill(Color(red: 1.0, green: 0.90, blue: 0.50))
                .overlay(
                    Hexagon()
                        .stroke(Color(red: 0.95, green: 0.78, blue: 0.30), lineWidth: 2)
                )

            Text(letter)
                .font(.custom("SnellRoundhand", size: 40))
                .foregroundStyle(Color(red: 0.44, green: 0.26, blue: 0.12))
        }
        .frame(width: 70, height: 70)
        .shadow(color: .black.opacity(0.08), radius: 4, x: 0, y: 3)
    }
}

private struct Hexagon: Shape {
    func path(in rect: CGRect) -> Path {
        let width = rect.width
        let height = rect.height
        let dx = width * 0.25
        let dy = height * 0.5

        var path = Path()
        path.move(to: CGPoint(x: width * 0.5, y: 0))
        path.addLine(to: CGPoint(x: width - dx, y: height * 0.25))
        path.addLine(to: CGPoint(x: width - dx, y: height * 0.75))
        path.addLine(to: CGPoint(x: width * 0.5, y: height))
        path.addLine(to: CGPoint(x: dx, y: height * 0.75))
        path.addLine(to: CGPoint(x: dx, y: height * 0.25))
        path.closeSubpath()
        return path
    }
}


