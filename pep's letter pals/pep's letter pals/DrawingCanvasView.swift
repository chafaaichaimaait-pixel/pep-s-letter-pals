//
//  DrawingCanvasView.swift
//  pep's letter pals
//
//  Un wrapper SwiftUI autour de PencilKit pour la pratique de l'écriture.
//

import SwiftUI
import PencilKit

struct DrawingCanvasView: UIViewRepresentable {
    @Binding var canvasView: PKCanvasView

    func makeUIView(context: Context) -> PKCanvasView {
        canvasView.drawingPolicy = .anyInput
        canvasView.alwaysBounceVertical = false
        canvasView.alwaysBounceHorizontal = false
        canvasView.isOpaque = false
        canvasView.backgroundColor = UIColor.clear
        canvasView.tool = PKInkingTool(.pen, color: .black, width: 5)
        return canvasView
    }

    func updateUIView(_ uiView: PKCanvasView, context: Context) {
        // Rien de spécial pour l’instant ; la liaison se fait via @Binding.
    }
}


