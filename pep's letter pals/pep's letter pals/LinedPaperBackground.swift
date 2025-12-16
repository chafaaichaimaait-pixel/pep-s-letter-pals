//
//  LinedPaperBackground.swift
//  pep's letter pals
//
//  Simple lined paper style background for practice / tutorial screens.
//

import SwiftUI

struct LinedPaperBackground: View {
    var body: some View {
        GeometryReader { geometry in
            ZStack {
                Color(red: 0.96, green: 0.98, blue: 1.0)
                    .ignoresSafeArea()

                let lineSpacing: CGFloat = 32
                let numberOfLines = Int(geometry.size.height / lineSpacing)

                ForEach(0...numberOfLines, id: \.self) { index in
                    let y = CGFloat(index) * lineSpacing
                    Path { path in
                        path.move(to: CGPoint(x: 0, y: y))
                        path.addLine(to: CGPoint(x: geometry.size.width, y: y))
                    }
                    .stroke(Color(red: 0.82, green: 0.90, blue: 0.98), lineWidth: index.isMultiple(of: 3) ? 2 : 1)
                    .opacity(index.isMultiple(of: 3) ? 0.8 : 0.4)
                }
            }
        }
    }
}

#Preview {
    LinedPaperBackground()
}


