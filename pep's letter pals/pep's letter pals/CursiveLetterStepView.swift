//
//  CursiveLetterStepView.swift
//  pep's letter pals
//
//  Kid‑friendly step‑by‑step view to learn one cursive letter.
//  Shows the letter on lined paper with a very simple text explanation.
//

import SwiftUI

struct CursiveLetterStepView: View {
    let letter: String

    private var isUppercase: Bool {
        letter == letter.uppercased()
    }

    private var displayLetter: String {
        isUppercase ? letter.uppercased() : letter.lowercased()
    }

    var body: some View {
        VStack(spacing: 16) {
            Text("How to write \(isUppercase ? \"uppercase\" : \"lowercase\") cursive \"\(displayLetter)\"")
                .font(.title2.bold())
                .multilineTextAlignment(.center)

            ZStack {
                LinedPaperBackground()

                GeometryReader { geo in
                    let width = geo.size.width
                    let height = geo.size.height

                    let baselineY = height * 0.7
                    let midlineY = height * 0.5
                    let topY = height * 0.25

                    // Big model letter in the centre
                    Text(displayLetter)
                        .font(.custom("SnellRoundhand", size: isUppercase ? 120 : 110))
                        .foregroundStyle(Color.gray.opacity(0.6))
                        .frame(width: width, height: height, alignment: .center)

                    // Helper lines
                    Path { path in
                        path.move(to: CGPoint(x: 0, y: topY))
                        path.addLine(to: CGPoint(x: width, y: topY))
                    }
                    .stroke(Color.blue.opacity(0.2), style: StrokeStyle(lineWidth: 1, dash: [4, 4]))

                    Path { path in
                        path.move(to: CGPoint(x: 0, y: midlineY))
                        path.addLine(to: CGPoint(x: width, y: midlineY))
                    }
                    .stroke(Color.purple.opacity(0.25), style: StrokeStyle(lineWidth: 1, dash: [4, 4]))

                    Path { path in
                        path.move(to: CGPoint(x: 0, y: baselineY))
                        path.addLine(to: CGPoint(x: width, y: baselineY))
                    }
                    .stroke(Color.red.opacity(0.35), lineWidth: 1.2)
                }
            }
            .frame(height: 260)
            .clipShape(RoundedRectangle(cornerRadius: 18))
            .overlay(
                RoundedRectangle(cornerRadius: 18)
                    .stroke(AppTheme.pastelBlue.opacity(0.4), lineWidth: 1.5)
            )

            VStack(alignment: .leading, spacing: 8) {
                ForEach(stepText(for: displayLetter), id: \.self) { step in
                    HStack(alignment: .top, spacing: 8) {
                        Text("•")
                        Text(step)
                    }
                }
            }
            .font(.body)
            .padding()
            .background(
                RoundedRectangle(cornerRadius: 14)
                    .fill(Color(.systemBackground).opacity(0.95))
            )
        }
        .padding(.horizontal)
    }
}

private func stepText(for letter: String) -> [String] {
    let lower = letter.lowercased()
    let isUpper = letter == letter.uppercased()

    switch lower {
    case "a":
        if isUpper {
            return [
                "Start just above the top line and slide your pen down and left.",
                "Curve up and over in a big loop to make the round top of A.",
                "Glide down and finish with a soft tail on the baseline."
            ]
        } else {
            return [
                "Begin on the red baseline and draw a tiny hook up toward the middle line.",
                "Go around in a full round loop back to the baseline.",
                "Finish with a short straight stroke and a little curved tail to the right."
            ]
        }
    case "b":
        if isUpper {
            return [
                "Start at the top line and pull a long straight line down to the baseline.",
                "From the top, draw a round upper loop that touches the middle line.",
                "Add a second round loop under the first one and end with a smooth exit stroke."
            ]
        } else {
            return [
                "Begin on the baseline and draw a tall line up to the top line.",
                "From the top, make a small round loop that comes back toward the middle line.",
                "Curve gently down to the baseline and add a tiny tail for the next letter."
            ]
        }
    default:
        if isUpper {
            return [
                "Start at the top line and follow a smooth curve or straight stroke down.",
                "Add the main loop or body of the capital letter in one soft motion.",
                "Finish with a neat tail so the letter can join the next one."
            ]
        } else {
            return [
                "Place your pen on the baseline and make a small entry stroke toward the middle line.",
                "Draw the main loop or curve of the letter in one smooth motion.",
                "End on the baseline with a soft tail that points to the next letter."
            ]
        }
    }
}


