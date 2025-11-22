//
//  Spacing.swift
//  Compagni di Viaggi
//
//  Spacing System
//

import SwiftUI

enum AppSpacing {
    // MARK: - Base Spacing (4pt grid)
    static let xxxs: CGFloat = 4
    static let xxs: CGFloat = 8
    static let xs: CGFloat = 12
    static let sm: CGFloat = 16
    static let md: CGFloat = 20
    static let lg: CGFloat = 24
    static let xl: CGFloat = 32
    static let xxl: CGFloat = 40
    static let xxxl: CGFloat = 48

    // MARK: - Common Use Cases
    static let padding = sm // 16
    static let cardPadding = sm // 16
    static let sectionSpacing = lg // 24
    static let itemSpacing = xs // 12

    // MARK: - Corner Radius
    static let radiusSmall: CGFloat = 8
    static let radiusMedium: CGFloat = 12
    static let radiusLarge: CGFloat = 16
    static let radiusRound: CGFloat = 999
}
