//
//  ProfileService.swift
//  Compagni di Viaggi
//
//  Profile Service
//

import Foundation

class ProfileService {
    static let shared = ProfileService()
    private let apiClient = APIClient.shared

    private init() {}

    // MARK: - Get User Profile
    func getUserProfile(userId: Int) async throws -> User {
        return try await apiClient.request(
            endpoint: "/users/\(userId)",
            method: .get
        )
    }

    // MARK: - Get Featured Users
    func getFeaturedUsers(limit: Int = 6) async throws -> [User] {
        return try await apiClient.request(
            endpoint: "/users/featured",
            method: .get,
            parameters: ["limit": "\(limit)"]
        )
    }

    // MARK: - Search Users
    func searchUsers(query: String, filters: [String: String] = [:]) async throws -> [User] {
        var params = filters
        params["q"] = query

        return try await apiClient.request(
            endpoint: "/users/search",
            method: .get,
            parameters: params
        )
    }

    // MARK: - Get User Preferences
    func getUserPreferences(userId: Int) async throws -> [UserPreference] {
        return try await apiClient.request(
            endpoint: "/users/\(userId)/preferences",
            method: .get
        )
    }

    // MARK: - Get User Languages
    func getUserLanguages(userId: Int) async throws -> [UserLanguage] {
        return try await apiClient.request(
            endpoint: "/users/\(userId)/languages",
            method: .get
        )
    }

    // MARK: - Get User Badges
    func getUserBadges(userId: Int) async throws -> [Badge] {
        return try await apiClient.request(
            endpoint: "/users/\(userId)/badges",
            method: .get
        )
    }

    // MARK: - Upload Profile Photo
    func uploadProfilePhoto(imageData: Data) async throws -> String {
        let data = try await apiClient.uploadFile(
            endpoint: "/upload/profile-photo",
            fileData: imageData,
            fileName: "profile.jpg",
            mimeType: "image/jpeg",
            fieldName: "profile_photo"
        )

        struct UploadResponse: Codable {
            let filename: String
        }

        let response = try JSONDecoder().decode(UploadResponse.self, from: data)
        return response.filename
    }
}
