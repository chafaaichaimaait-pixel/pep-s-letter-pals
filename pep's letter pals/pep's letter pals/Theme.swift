//
//  Theme.swift
//  pep's letter pals
//
//  Simple theme helpers for pastel blue look & feel.
//

import SwiftUI

enum AppTheme {
    /// Main pastel blue accent.
    static let pastelBlue = Color(red: 0.73, green: 0.84, blue: 0.98)
    /// Softer background variant.
    static let pastelBlueBackground = Color(red: 0.90, green: 0.94, blue: 1.0)
    /// Accent gradient for headers / highlights.
    static let headerGradient = LinearGradient(
        colors: [
            Color(red: 0.69, green: 0.81, blue: 0.98),
            Color(red: 0.80, green: 0.88, blue: 1.0)
        ],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )
}


