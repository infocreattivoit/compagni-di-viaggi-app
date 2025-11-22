//
//  LoginView.swift
//  Compagni di Viaggi
//
//  Login Screen
//

import SwiftUI

struct LoginView: View {
    @EnvironmentObject var authViewModel: AuthViewModel
    @State private var email = ""
    @State private var password = ""
    @State private var showRegister = false

    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: AppSpacing.lg) {
                    // Logo and Title
                    VStack(spacing: AppSpacing.sm) {
                        Text("✈️")
                            .font(.system(size: 80))

                        Text("Compagni di Viaggi")
                            .font(AppTypography.h1)
                            .foregroundColor(AppColors.primary)

                        Text("Trova il tuo compagno di viaggio ideale")
                            .font(AppTypography.caption)
                            .foregroundColor(AppColors.textSecondary)
                            .multilineTextAlignment(.center)
                    }
                    .padding(.top, 40)

                    // Login Form
                    VStack(spacing: AppSpacing.sm) {
                        CustomTextField(
                            placeholder: "Email",
                            text: $email,
                            keyboardType: .emailAddress
                        )
                        .textInputAutocapitalization(.never)

                        CustomTextField(
                            placeholder: "Password",
                            text: $password,
                            isSecure: true
                        )

                        if let error = authViewModel.errorMessage {
                            Text(error)
                                .font(AppTypography.small)
                                .foregroundColor(AppColors.error)
                                .padding(.top, 4)
                        }

                        CustomButton(title: "Accedi", style: .primary) {
                            Task {
                                await authViewModel.login(email: email, password: password)
                            }
                        }
                        .padding(.top, AppSpacing.xs)
                        .disabled(authViewModel.isLoading)
                    }

                    // Register Link
                    VStack(spacing: AppSpacing.xs) {
                        Text("Non hai un account?")
                            .font(AppTypography.caption)
                            .foregroundColor(AppColors.textSecondary)

                        Button {
                            showRegister = true
                        } label: {
                            Text("Registrati ora")
                                .font(AppTypography.bodyBold)
                                .foregroundColor(AppColors.primary)
                        }
                    }
                    .padding(.top, AppSpacing.md)

                    Spacer()
                }
                .padding(AppSpacing.padding)
            }
            .navigationBarHidden(true)
            .overlay {
                if authViewModel.isLoading {
                    OverlayLoadingView()
                }
            }
            .sheet(isPresented: $showRegister) {
                RegisterView()
                    .environmentObject(authViewModel)
            }
        }
    }
}

// MARK: - Preview
struct LoginView_Previews: PreviewProvider {
    static var previews: some View {
        LoginView()
            .environmentObject(AuthViewModel())
    }
}
