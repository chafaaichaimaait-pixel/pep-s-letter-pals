//
//  LetterCopyBoardView.swift
//  pep's letter pals
//
//  Small practice board under the tutorial so kids can copy the letter.
//

import SwiftUI
import PencilKit

struct LetterCopyBoardView: View {
    let letter: String
    @State private var canvasView = PKCanvasView()

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Copy the letter here")
                .font(.headline)

            ZStack {
                LinedPaperBackground()

                // Faint model letter to trace over
                Text(letter)
                    .font(.custom("SnellRoundhand", size: 90))
                    .foregroundStyle(Color.gray.opacity(0.25))

                RoundedRectangle(cornerRadius: 16)
                    .stroke(AppTheme.pastelBlue.opacity(0.8), lineWidth: 2)

                DrawingCanvasView(canvasView: $canvasView)
                    .clipShape(RoundedRectangle(cornerRadius: 16))
            }
            .frame(height: 200)

            HStack {
                Button("Clear") {
                    canvasView.drawing = PKDrawing()
                }
                .buttonStyle(.borderedProminent)
                .tint(AppTheme.pastelBlue)

                Text("Try to keep your strokes between the lines.")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            }
        }
        .padding(.horizontal)
    }
}


