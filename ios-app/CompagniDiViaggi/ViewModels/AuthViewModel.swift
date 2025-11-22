//
//  AuthViewModel.swift
//  Compagni di Viaggi
//
//  Authentication ViewModel
//

import Foundation
import SwiftUI

@MainActor
class AuthViewModel: ObservableObject {
    @Published var isAuthenticated = false
    @Published var currentUser: User?
    @Published var isLoading = false
    @Published var errorMessage: String?

    private let authService = AuthService.shared

    init() {
        checkAuthStatus()
    }

    // MARK: - Check Auth Status
    func checkAuthStatus() {
        if KeychainManager.shared.getAccessToken() != nil {
            isAuthenticated = true
            currentUser = UserDefaultsManager.shared.getCurrentUser()

            // Refresh user data
            Task {
                await fetchCurrentUser()
            }
        }
    }

    // MARK: - Login
    func login(email: String, password: String) async {
        isLoading = true
        errorMessage = nil

        do {
            let response = try await authService.login(email: email, password: password)

            // Save tokens
            KeychainManager.shared.saveAccessToken(response.accessToken)
            KeychainManager.shared.saveRefreshToken(response.refreshToken)

            // Save user
            UserDefaultsManager.shared.saveCurrentUser(response.user)

            // Update state
            currentUser = response.user
            isAuthenticated = true

        } catch {
            errorMessage = error.localizedDescription
        }

        isLoading = false
    }

    // MARK: - Register
    func register(request: RegisterRequest) async -> Bool {
        isLoading = true
        errorMessage = nil

        do {
            let response = try await authService.register(request: request)

            // Save tokens
            KeychainManager.shared.saveAccessToken(response.accessToken)
            KeychainManager.shared.saveRefreshToken(response.refreshToken)

            // Save user
            UserDefaultsManager.shared.saveCurrentUser(response.user)

            // Update state
            currentUser = response.user
            isAuthenticated = true

            isLoading = false
            return true

        } catch {
            errorMessage = error.localizedDescription
            isLoading = false
            return false
        }
    }

    // MARK: - Logout
    func logout() async {
        do {
            try await authService.logout()
        } catch {
            print("Logout error: \(error)")
        }

        // Clear state
        isAuthenticated = false
        currentUser = nil
    }

    // MARK: - Fetch Current User
    func fetchCurrentUser() async {
        do {
            let user = try await authService.getCurrentUser()
            currentUser = user
            UserDefaultsManager.shared.saveCurrentUser(user)
        } catch {
            print("Error fetching user: \(error)")
        }
    }
}
