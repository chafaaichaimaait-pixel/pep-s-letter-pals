//
//  TutorialsView.swift
//  pep's letter pals
//
//  Vue pour les tutoriels de lettres cursives.
//

import SwiftUI

struct TutorialsView: View {
    @State private var isHeaderPulsing = false

    var body: some View {
        NavigationStack {
            List {
                Section("Lowercase cursive") {
                    ForEach(["a", "b", "c", "d", "e", "f", "g",
                             "h", "i", "j", "k", "l", "m", "n",
                             "o", "p", "q", "r", "s", "t", "u",
                             "v", "w", "x", "y", "z"], id: \.self) { letter in
                        NavigationLink(value: letter) {
                            HStack {
                                Text("Cursive \"\(letter)\"")
                                Spacer()
                                Image(systemName: "hand.draw")
                                    .foregroundStyle(.secondary)
                            }
                        }
                    }
                }

                Section("Uppercase cursive") {
                    ForEach(["A", "B", "C", "D", "E", "F", "G",
                             "H", "I", "J", "K", "L", "M", "N",
                             "O", "P", "Q", "R", "S", "T", "U",
                             "V", "W", "X", "Y", "Z"], id: \.self) { letter in
                        NavigationLink(value: letter) {
                            HStack {
                                Text("Cursive \"\(letter)\"")
                                Spacer()
                                Image(systemName: "hand.draw.fill")
                                    .foregroundStyle(.secondary)
                            }
                        }
                    }
                }
            }
            .navigationTitle("Cursive alphabet")
            .toolbarBackground(AppTheme.pastelBlueBackground, for: .navigationBar)
            .toolbarBackground(.visible, for: .navigationBar)
            .overlay(alignment: .top) {
                VStack(spacing: 8) {
                    HStack {
                        MascotView()
                        Spacer()
                    }
                    .padding(.horizontal)

                    RoundedRectangle(cornerRadius: 18)
                        .fill(AppTheme.headerGradient)
                        .frame(height: 84)
                        .overlay {
                            VStack(spacing: 4) {
                                Text("Step‑by‑step cursive")
                                    .font(.headline)
                                Text("Learn each lowercase and uppercase letter, stroke by stroke.")
                                    .font(.subheadline)
                                    .foregroundStyle(.secondary)
                            }
                            .padding(.horizontal)
                        }
                        .padding(.horizontal)
                        .scaleEffect(isHeaderPulsing ? 1.02 : 0.98)
                        .animation(
                            .easeInOut(duration: 1.5)
                                .repeatForever(autoreverses: true),
                            value: isHeaderPulsing
                        )

                    Spacer()
                }
                .padding(.top, 4)
            }
            .onAppear {
                isHeaderPulsing = true
            }
            .navigationDestination(for: String.self) { letter in
                LetterTutorialDetailView(letter: letter)
            }
        }
    }
}

struct LetterTutorialDetailView: View {
    let letter: String

    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                CursiveLetterStepView(letter: letter)
                    .padding(.top, 8)

                LetterCopyBoardView(letter: letter)

                Text("Tip: trace this letter slowly on the practice board, then try to join it with the letters before and after in simple words.")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)

                Spacer(minLength: 16)
            }
            .padding(.bottom, 24)
        }
        .background(LinedPaperBackground().ignoresSafeArea())
        .navigationTitle("Letter \(letter)")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    TutorialsView()
}


