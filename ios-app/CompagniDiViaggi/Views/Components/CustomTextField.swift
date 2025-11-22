//
//  CustomTextField.swift
//  Compagni di Viaggi
//
//  Reusable Text Field Component
//

import SwiftUI

struct CustomTextField: View {
    let placeholder: String
    @Binding var text: String
    var isSecure: Bool = false
    var keyboardType: UIKeyboardType = .default

    var body: some View {
        Group {
            if isSecure {
                SecureField(placeholder, text: $text)
            } else {
                TextField(placeholder, text: $text)
                    .keyboardType(keyboardType)
            }
        }
        .font(AppTypography.body)
        .padding()
        .background(AppColors.backgroundSecondary)
        .cornerRadius(AppSpacing.radiusSmall)
        .overlay(
            RoundedRectangle(cornerRadius: AppSpacing.radiusSmall)
                .stroke(AppColors.border, lineWidth: 1)
        )
    }
}

// MARK: - Preview
struct CustomTextField_Previews: PreviewProvider {
    static var previews: some View {
        VStack(spacing: 16) {
            CustomTextField(placeholder: "Email", text: .constant(""))
            CustomTextField(placeholder: "Password", text: .constant(""), isSecure: true)
        }
        .padding()
    }
}
