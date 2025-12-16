//
//  TipIllustrations.swift
//  pep's letter pals
//
//  SwiftUI illustrations for tips, based on the images provided.
//

import SwiftUI

// Illustration de la prise de crayon correcte (Tripod Grip)
struct TripodGripIllustration: View {
    var body: some View {
        ZStack {
            // Fond blanc
            RoundedRectangle(cornerRadius: 12)
                .fill(Color.white)
                .shadow(color: .black.opacity(0.1), radius: 4, x: 0, y: 2)
            
            VStack(spacing: 8) {
                // Main tenant le crayon (vue de côté)
                ZStack {
                    // Crayon
                    RoundedRectangle(cornerRadius: 2)
                        .fill(Color.red)
                        .frame(width: 80, height: 6)
                        .rotationEffect(.degrees(-25))
                        .offset(x: -15, y: -10)
                    
                    // Pouce (numéro 2)
                    Ellipse()
                        .fill(Color(red: 0.95, green: 0.85, blue: 0.75))
                        .frame(width: 20, height: 28)
                        .offset(x: -25, y: -5)
                        .overlay(
                            Text("2")
                                .font(.system(size: 10, weight: .bold))
                                .offset(x: -25, y: -5)
                        )
                    
                    // Index (numéro 3)
                    Ellipse()
                        .fill(Color(red: 0.95, green: 0.85, blue: 0.75))
                        .frame(width: 18, height: 32)
                        .offset(x: -20, y: -12)
                        .overlay(
                            Text("3")
                                .font(.system(size: 10, weight: .bold))
                                .offset(x: -20, y: -12)
                        )
                    
                    // Majeur (numéro 1) - support du crayon
                    Ellipse()
                        .fill(Color(red: 0.95, green: 0.85, blue: 0.75))
                        .frame(width: 16, height: 30)
                        .offset(x: -15, y: -8)
                        .overlay(
                            Text("1")
                                .font(.system(size: 10, weight: .bold))
                                .offset(x: -15, y: -8)
                        )
                    
                    // Paume de la main
                    Ellipse()
                        .fill(Color(red: 0.95, green: 0.85, blue: 0.75))
                        .frame(width: 50, height: 40)
                        .offset(x: 0, y: 15)
                }
                .frame(width: 100, height: 80)
                
                // Légende
                VStack(alignment: .leading, spacing: 2) {
                    Text("1 - Tall Finger (side)")
                        .font(.caption2)
                    Text("2 - Thumb (pad)")
                        .font(.caption2)
                    Text("3 - Pointing Finger (tip)")
                        .font(.caption2)
                    Text("All fingers are slightly bent.")
                        .font(.caption2)
                        .foregroundStyle(.secondary)
                }
                .padding(.horizontal, 4)
            }
            .padding(8)
        }
        .frame(width: 120, height: 140)
    }
}

// Illustration des règles d'écriture
struct HandwritingRulesIllustration: View {
    var body: some View {
        ZStack {
            // Fond blanc
            RoundedRectangle(cornerRadius: 12)
                .fill(Color.white)
                .shadow(color: .black.opacity(0.1), radius: 4, x: 0, y: 2)
            
            VStack(spacing: 6) {
                // Titre
                Text("Handwriting Rules")
                    .font(.caption.bold())
                    .foregroundStyle(.black)
                
                // Lignes de cahier
                VStack(spacing: 4) {
                    // Top line
                    Rectangle()
                        .fill(Color.blue.opacity(0.3))
                        .frame(height: 1)
                    
                    // Mid line (pointillée)
                    HStack(spacing: 2) {
                        ForEach(0..<8) { _ in
                            Circle()
                                .fill(Color.purple.opacity(0.3))
                                .frame(width: 2, height: 1)
                        }
                    }
                    
                    // Baseline (rouge)
                    Rectangle()
                        .fill(Color.red.opacity(0.4))
                        .frame(height: 1.5)
                }
                .frame(width: 100)
                
                // Exemples de lettres
                HStack(spacing: 3) {
                    // Lettres courtes
                    Text("ace")
                        .font(.system(size: 12, design: .serif))
                        .foregroundStyle(.black)
                    
                    // Lettres hautes
                    Text("bd")
                        .font(.system(size: 14, design: .serif))
                        .foregroundStyle(.black)
                    
                    // Lettres basses
                    Text("gj")
                        .font(.system(size: 12, design: .serif))
                        .foregroundStyle(.black)
                }
                
                // Règles textuelles
                VStack(alignment: .leading, spacing: 2) {
                    Text("• Letters touch bottom")
                        .font(.caption2)
                    Text("• Tall letters touch top")
                        .font(.caption2)
                    Text("• Same size letters")
                        .font(.caption2)
                }
                .foregroundStyle(.secondary)
                .padding(.top, 2)
            }
            .padding(8)
        }
        .frame(width: 120, height: 140)
    }
}

// Vue combinée pour afficher l'illustration appropriée
struct TipIllustrationView: View {
    let type: TipIllustrationType
    
    enum TipIllustrationType {
        case tripodGrip
        case handwritingRules
    }
    
    var body: some View {
        Group {
            switch type {
            case .tripodGrip:
                TripodGripIllustration()
            case .handwritingRules:
                HandwritingRulesIllustration()
            }
        }
    }
}

#Preview {
    HStack {
        TripodGripIllustration()
        HandwritingRulesIllustration()
    }
    .padding()
}

