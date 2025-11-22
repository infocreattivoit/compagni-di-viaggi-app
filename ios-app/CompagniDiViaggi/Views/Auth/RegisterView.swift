//
//  RegisterView.swift
//  Compagni di Viaggi
//
//  Registration Screen
//

import SwiftUI

struct RegisterView: View {
    @Environment(\.dismiss) var dismiss
    @EnvironmentObject var authViewModel: AuthViewModel

    @State private var email = ""
    @State private var password = ""
    @State private var passwordConfirm = ""
    @State private var username = ""
    @State private var firstName = ""
    @State private var lastName = ""
    @State private var dateOfBirth = Date()
    @State private var gender: Gender = .preferNotToSay
    @State private var city = ""
    @State private var country = ""

    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: AppSpacing.lg) {
                    Text("Crea il tuo account")
                        .font(AppTypography.h2)
                        .foregroundColor(AppColors.textPrimary)
                        .padding(.top, AppSpacing.sm)

                    VStack(spacing: AppSpacing.sm) {
                        // Email
                        CustomTextField(
                            placeholder: "Email *",
                            text: $email,
                            keyboardType: .emailAddress
                        )
                        .textInputAutocapitalization(.never)

                        // Username
                        CustomTextField(
                            placeholder: "Username *",
                            text: $username
                        )
                        .textInputAutocapitalization(.never)

                        // Password
                        CustomTextField(
                            placeholder: "Password *",
                            text: $password,
                            isSecure: true
                        )

                        CustomTextField(
                            placeholder: "Conferma Password *",
                            text: $passwordConfirm,
                            isSecure: true
                        )

                        // Name
                        CustomTextField(
                            placeholder: "Nome *",
                            text: $firstName
                        )

                        CustomTextField(
                            placeholder: "Cognome *",
                            text: $lastName
                        )

                        // Date of Birth
                        VStack(alignment: .leading, spacing: 4) {
                            Text("Data di Nascita *")
                                .font(AppTypography.caption)
                                .foregroundColor(AppColors.textSecondary)

                            DatePicker("", selection: $dateOfBirth, displayedComponents: .date)
                                .datePickerStyle(.compact)
                                .labelsHidden()
                        }

                        // Gender
                        VStack(alignment: .leading, spacing: 4) {
                            Text("Genere")
                                .font(AppTypography.caption)
                                .foregroundColor(AppColors.textSecondary)

                            Picker("Genere", selection: $gender) {
                                ForEach(Gender.allCases, id: \.self) { gender in
                                    Text(gender.displayName).tag(gender)
                                }
                            }
                            .pickerStyle(.segmented)
                        }

                        // City & Country
                        CustomTextField(
                            placeholder: "Città (opzionale)",
                            text: $city
                        )

                        CustomTextField(
                            placeholder: "Paese (opzionale)",
                            text: $country
                        )

                        if let error = authViewModel.errorMessage {
                            Text(error)
                                .font(AppTypography.small)
                                .foregroundColor(AppColors.error)
                                .padding(.top, 4)
                        }

                        CustomButton(title: "Registrati", style: .primary) {
                            Task {
                                let formatter = ISO8601DateFormatter()
                                formatter.formatOptions = [.withFullDate]

                                let request = RegisterRequest(
                                    email: email,
                                    password: password,
                                    passwordConfirm: passwordConfirm,
                                    username: username,
                                    firstName: firstName,
                                    lastName: lastName,
                                    dateOfBirth: formatter.string(from: dateOfBirth),
                                    gender: gender.rawValue,
                                    city: city.isEmpty ? nil : city,
                                    country: country.isEmpty ? nil : country
                                )

                                let success = await authViewModel.register(request: request)
                                if success {
                                    dismiss()
                                }
                            }
                        }
                        .padding(.top, AppSpacing.xs)
                        .disabled(authViewModel.isLoading)
                    }

                    Spacer()
                }
                .padding(AppSpacing.padding)
            }
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Annulla") {
                        dismiss()
                    }
                }
            }
            .overlay {
                if authViewModel.isLoading {
                    OverlayLoadingView()
                }
            }
        }
    }
}

// MARK: - Preview
struct RegisterView_Previews: PreviewProvider {
    static var previews: some View {
        RegisterView()
            .environmentObject(AuthViewModel())
    }
}
