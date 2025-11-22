//
//  CustomButton.swift
//  Compagni di Viaggi
//
//  Reusable Button Component
//

import SwiftUI

struct CustomButton: View {
    let title: String
    let style: ButtonStyle
    let action: () -> Void

    enum ButtonStyle {
        case primary
        case secondary
        case outline
        case destructive

        var backgroundColor: Color {
            switch self {
            case .primary: return AppColors.primary
            case .secondary: return AppColors.secondary
            case .outline: return Color.clear
            case .destructive: return AppColors.error
            }
        }

        var foregroundColor: Color {
            switch self {
            case .primary, .secondary, .destructive: return .white
            case .outline: return AppColors.primary
            }
        }

        var borderColor: Color? {
            switch self {
            case .outline: return AppColors.primary
            default: return nil
            }
        }
    }

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(AppTypography.bodyBold)
                .foregroundColor(style.foregroundColor)
                .frame(maxWidth: .infinity)
                .frame(height: 48)
                .background(style.backgroundColor)
                .cornerRadius(AppSpacing.radiusSmall)
                .overlay(
                    RoundedRectangle(cornerRadius: AppSpacing.radiusSmall)
                        .stroke(style.borderColor ?? Color.clear, lineWidth: 1.5)
                )
        }
    }
}

// MARK: - Preview
struct CustomButton_Previews: PreviewProvider {
    static var previews: some View {
        VStack(spacing: 16) {
            CustomButton(title: "Primary Button", style: .primary) {}
            CustomButton(title: "Secondary Button", style: .secondary) {}
            CustomButton(title: "Outline Button", style: .outline) {}
            CustomButton(title: "Destructive Button", style: .destructive) {}
        }
        .padding()
    }
}
