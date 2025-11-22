//
//  Colors.swift
//  Compagni di Viaggi
//
//  App Color Palette
//

import SwiftUI

enum AppColors {
    // MARK: - Primary Colors
    static let primary = Color(hex: "667eea")
    static let secondary = Color(hex: "764ba2")

    // MARK: - Status Colors
    static let success = Color(hex: "48bb78")
    static let error = Color(hex: "f56565")
    static let warning = Color(hex: "ed8936")
    static let info = Color(hex: "4299e1")

    // MARK: - Background Colors
    static let background = Color(hex: "ffffff")
    static let backgroundSecondary = Color(hex: "f7fafc")
    static let surface = Color.white

    // MARK: - Text Colors
    static let textPrimary = Color(hex: "2d3748")
    static let textSecondary = Color(hex: "718096")
    static let textTertiary = Color(hex: "a0aec0")

    // MARK: - Border Colors
    static let border = Color(hex: "e2e8f0")
    static let borderLight = Color(hex: "edf2f7")

    // MARK: - Gradient
    static let gradient = LinearGradient(
        colors: [primary, secondary],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )
}

// MARK: - Color Extension for Hex
extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 3: // RGB (12-bit)
            (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6: // RGB (24-bit)
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8: // ARGB (32-bit)
            (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (255, 0, 0, 0)
        }

        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue:  Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
}
