//
//  TipsView.swift
//  pep's letter pals
//
//  Section Conseils (texte + futur support vidéo).
//

import SwiftUI

struct TipsView: View {
    var body: some View {
        NavigationStack {
            List {
                Section("Pencil grip") {
                    TipRowView(
                        title: "Relaxed tripod grip",
                        description: "Hold the pencil between thumb and index finger, resting lightly on the middle finger. Keep your fingers relaxed so your strokes stay smooth.",
                        imageName: nil,
                        systemImage: "hand.draw",
                        illustrationType: .tripodGrip
                    )
                    TipRowView(
                        title: "Light pressure",
                        description: "Press just enough to see the line clearly. Too much pressure makes curves stiff and tires your hand quickly.",
                        imageName: nil,
                        systemImage: "scribble.variable",
                        illustrationType: .handwritingRules
                    )
                }

                Section("Posture") {
                    TipRowView(
                        title: "Comfortable posture",
                        description: "Sit with your back straight, shoulders relaxed and both feet on the floor. Your forearm should slide easily across the table.",
                        imageName: nil,
                        systemImage: "figure.seated.side",
                        illustrationType: nil
                    )
                    TipRowView(
                        title: "Paper angle",
                        description: "Tilt the paper slightly: to the right if you are right‑handed, to the left if you are left‑handed. This helps your wrist move naturally.",
                        imageName: nil,
                        systemImage: "square.split.diagonal.2x2",
                        illustrationType: nil
                    )
                }

                Section("Rhythm & progress") {
                    TipRowView(
                        title: "Short, regular sessions",
                        description: "Practice 10–15 minutes at a time, but often. Consistency builds muscle memory faster than long, rare sessions.",
                        imageName: nil,
                        systemImage: "clock",
                        illustrationType: nil
                    )
                    TipRowView(
                        title: "Start with basic strokes",
                        description: "Begin with loops, waves and straight up‑strokes / down‑strokes before moving on to full letters and words.",
                        imageName: nil,
                        systemImage: "pencil.and.outline",
                        illustrationType: nil
                    )
                }
            }
            .background(AppTheme.pastelBlueBackground.ignoresSafeArea())
            .navigationTitle("Writing tips")
        }
    }
}

struct TipRowView: View {
    let title: String
    let description: String
    let imageName: String?
    let systemImage: String
    let illustrationType: TipIllustrationView.TipIllustrationType?

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            HStack(alignment: .top, spacing: 12) {
                ZStack {
                    if let illustrationType {
                        TipIllustrationView(type: illustrationType)
                            .scaleEffect(0.45)
                            .frame(width: 56, height: 56)
                    } else if let imageName,
                       let _ = UIImage(named: imageName) {
                        Image(imageName)
                            .resizable()
                            .scaledToFit()
                            .frame(width: 56, height: 56)
                    } else {
                        Image(systemName: systemImage)
                            .font(.system(size: 26))
                            .foregroundStyle(AppTheme.pastelBlue)
                            .frame(width: 56, height: 56)
                    }
                }

                VStack(alignment: .leading, spacing: 4) {
                    Text(title)
                        .font(.headline)
                    Text(description)
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
            }
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    TipsView()
}


