//
//  AuthService.swift
//  Compagni di Viaggi
//
//  Authentication Service
//

import Foundation

class AuthService {
    static let shared = AuthService()
    private let apiClient = APIClient.shared

    private init() {}

    // MARK: - Register
    func register(request: RegisterRequest) async throws -> AuthResponse {
        return try await apiClient.request(
            endpoint: "/auth/register",
            method: .post,
            body: request,
            requiresAuth: false
        )
    }

    // MARK: - Login
    func login(email: String, password: String) async throws -> AuthResponse {
        let request = LoginRequest(email: email, password: password)
        return try await apiClient.request(
            endpoint: "/auth/login",
            method: .post,
            body: request,
            requiresAuth: false
        )
    }

    // MARK: - Logout
    func logout() async throws {
        let _: APIResponse<String> = try await apiClient.request(
            endpoint: "/auth/logout",
            method: .post
        )

        // Clear local storage
        KeychainManager.shared.deleteAll()
        UserDefaultsManager.shared.clearAll()
    }

    // MARK: - Refresh Token
    func refreshToken() async throws -> AuthResponse {
        guard let refreshToken = KeychainManager.shared.getRefreshToken() else {
            throw NetworkError.unauthorized
        }

        return try await apiClient.request(
            endpoint: "/auth/refresh-token",
            method: .post,
            parameters: ["refresh_token": refreshToken],
            requiresAuth: false
        )
    }

    // MARK: - Get Current User
    func getCurrentUser() async throws -> User {
        return try await apiClient.request(
            endpoint: "/users/me",
            method: .get
        )
    }

    // MARK: - Update Profile
    func updateProfile(userId: Int, updates: [String: Any]) async throws -> User {
        return try await apiClient.request(
            endpoint: "/users/me",
            method: .put,
            parameters: updates
        )
    }
}
