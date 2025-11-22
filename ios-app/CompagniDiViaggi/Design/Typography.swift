//
//  Typography.swift
//  Compagni di Viaggi
//
//  Typography System
//

import SwiftUI

enum AppTypography {
    // MARK: - Headings
    static let h1 = Font.system(size: 28, weight: .bold)
    static let h2 = Font.system(size: 22, weight: .semibold)
    static let h3 = Font.system(size: 18, weight: .semibold)
    static let h4 = Font.system(size: 16, weight: .semibold)

    // MARK: - Body
    static let body = Font.system(size: 16, weight: .regular)
    static let bodyBold = Font.system(size: 16, weight: .semibold)

    // MARK: - Caption
    static let caption = Font.system(size: 14, weight: .regular)
    static let captionBold = Font.system(size: 14, weight: .semibold)

    // MARK: - Small
    static let small = Font.system(size: 12, weight: .regular)
    static let smallBold = Font.system(size: 12, weight: .semibold)
}

// MARK: - Text Style Modifier
struct TextStyle: ViewModifier {
    let font: Font
    let color: Color

    func body(content: Content) -> some View {
        content
            .font(font)
            .foregroundColor(color)
    }
}

extension View {
    func textStyle(font: Font, color: Color = AppColors.textPrimary) -> some View {
        modifier(TextStyle(font: font, color: color))
    }
}
