//
//  PracticeView.swift
//  pep's letter pals
//
//  Vue principale de pratique avec canevas PencilKit.
//

import SwiftUI
import PencilKit

/// Interactive practice area: single letters, connections and full words.
struct PracticeView: View {
    @State private var canvasView = PKCanvasView()
    @State private var selectedMode: PracticeMode = .letters
    @State private var targetText: String = "abc"
    @State private var isModelBouncing = false
    @State private var showCelebration = false

    var body: some View {
        NavigationStack {
            VStack(spacing: 16) {
                Picker("Mode", selection: $selectedMode) {
                    ForEach(PracticeMode.allCases, id: \.self) { mode in
                        Text(mode.title).tag(mode)
                    }
                }
                .pickerStyle(.segmented)
                .padding(.horizontal)

                HStack {
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Model")
                            .font(.headline)
                        Text(selectedMode.subtitle)
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }

                    Text(targetText)
                        .font(.system(size: 32, weight: .semibold, design: .serif))
                        .padding(10)
                        .background(
                            RoundedRectangle(cornerRadius: 10)
                                .fill(AppTheme.pastelBlueBackground)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 10)
                                        .stroke(AppTheme.pastelBlue, lineWidth: 1.5)
                                )
                        )
                        .scaleEffect(isModelBouncing ? 1.05 : 0.95)
                        .animation(
                            .easeInOut(duration: 1.2)
                                .repeatForever(autoreverses: true),
                            value: isModelBouncing
                        )

                    Spacer()
                    Button("Clear") {
                        canvasView.drawing = PKDrawing()
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(AppTheme.pastelBlue)
                }
                .padding(.horizontal)

                ZStack {
                    RoundedRectangle(cornerRadius: 16)
                        .stroke(style: StrokeStyle(lineWidth: 2, dash: [10]))
                        .foregroundColor(AppTheme.pastelBlue)

                    DrawingCanvasView(canvasView: $canvasView)
                        .clipShape(RoundedRectangle(cornerRadius: 16))
                }
                .padding()

                Text("Use your finger or Apple Pencil to trace over the model. Focus on smooth curves and a consistent slant.")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)

                Button {
                    showCelebration = true
                    SoundManager.shared.playSuccessEffect()
                } label: {
                    HStack(spacing: 8) {
                        Image(systemName: "star.fill")
                        Text("I’m done!")
                    }
                    .padding(.horizontal, 18)
                    .padding(.vertical, 10)
                    .background(
                        Capsule()
                            .fill(AppTheme.pastelBlue)
                    )
                    .foregroundStyle(Color.white)
                }
                .padding(.bottom, 8)

                Spacer(minLength: 0)
            }
            .background(LinedPaperBackground().ignoresSafeArea())
            .navigationTitle("Practice")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Menu {
                        Section("Letters") {
                            Button("abc") {
                                selectedMode = .letters
                                targetText = "abc"
                            }
                            Button("loop pattern") {
                                selectedMode = .letters
                                targetText = "llll"
                            }
                        }

                        Section("Connections") {
                            Button("an") {
                                selectedMode = .connections
                                targetText = "an"
                            }
                            Button("oo") {
                                selectedMode = .connections
                                targetText = "oo"
                            }
                            Button("st") {
                                selectedMode = .connections
                                targetText = "st"
                            }
                        }

                        Section("Words") {
                            Button("hello") {
                                selectedMode = .words
                                targetText = "hello"
                            }
                            Button("cursive") {
                                selectedMode = .words
                                targetText = "cursive"
                            }
                            Button("calligraphy") {
                                selectedMode = .words
                                targetText = "calligraphy"
                            }
                        }
                    } label: {
                        Label("Choose model", systemImage: "textformat")
                    }
                }
            }
            .onAppear {
                isModelBouncing = true
            }
            .overlay {
                CelebrationOverlay(isVisible: $showCelebration)
            }
        }
    }
}

enum PracticeMode: CaseIterable {
    case letters
    case connections
    case words

    var title: String {
        switch self {
        case .letters:
            return "Letters"
        case .connections:
            return "Connections"
        case .words:
            return "Words"
        }
    }

    var subtitle: String {
        switch self {
        case .letters:
            return "Single letters – focus on shapes and rhythm."
        case .connections:
            return "Practice smooth joins between letters."
        case .words:
            return "Write full words with consistent style."
        }
    }
}

#Preview {
    PracticeView()
}

/// Simple confetti-like overlay to celebrate practice completion.
struct CelebrationOverlay: View {
    @Binding var isVisible: Bool
    @State private var animate = false

    var body: some View {
        ZStack {
            if isVisible {
                Color.black.opacity(0.35)
                    .ignoresSafeArea()
                    .transition(.opacity)
                    .onTapGesture {
                        withAnimation {
                            isVisible = false
                        }
                    }

                VStack(spacing: 16) {
                    ZStack {
                        ForEach(0..<30, id: \.self) { index in
                            Circle()
                                .fill(index.isMultiple(of: 2) ? AppTheme.pastelBlue : Color.white)
                                .frame(width: 6, height: 6)
                                .offset(
                                    x: animate ? CGFloat.random(in: -120...120) : 0,
                                    y: animate ? CGFloat.random(in: -80...80) : 0
                                )
                                .opacity(0.8)
                                .animation(
                                    .easeInOut(duration: 1.2)
                                        .repeatForever(autoreverses: true)
                                        .delay(Double(index) * 0.02),
                                    value: animate
                                )
                        }

                        MascotView()
                            .scaleEffect(animate ? 1.1 : 1.0)
                            .animation(.spring(response: 0.6, dampingFraction: 0.6), value: animate)
                    }
                    .frame(height: 160)

                    Text("Great job!")
                        .font(.title)
                        .bold()

                    Text("You finished this practice. Keep going to make your handwriting super smooth.")
                        .font(.body)
                        .multilineTextAlignment(.center)
                        .foregroundStyle(.secondary)
                        .padding(.horizontal)

                    Button("Keep practicing") {
                        withAnimation {
                            isVisible = false
                        }
                    }
                    .padding(.horizontal, 24)
                    .padding(.vertical, 10)
                    .background(
                        Capsule()
                            .fill(Color.white)
                    )
                    .foregroundStyle(.black)
                }
                .padding()
                .background(
                    RoundedRectangle(cornerRadius: 24)
                        .fill(AppTheme.pastelBlueBackground)
                        .shadow(color: .black.opacity(0.2), radius: 12, x: 0, y: 6)
                )
                .padding(32)
                .transition(.scale.combined(with: .opacity))
                .onAppear {
                    animate = true
                }
            }
        }
    }
}



