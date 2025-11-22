//
//  ProfileViewModel.swift
//  Compagni di Viaggi
//
//  Profile ViewModel
//

import Foundation
import SwiftUI

@MainActor
class ProfileViewModel: ObservableObject {
    @Published var user: User?
    @Published var preferences: [UserPreference] = []
    @Published var languages: [UserLanguage] = []
    @Published var badges: [Badge] = []
    @Published var reviews: [Review] = []
    @Published var reviewStats: ReviewStats?
    @Published var isLoading = false
    @Published var errorMessage: String?

    private let profileService = ProfileService.shared
    private let reviewService = ReviewService.shared

    // MARK: - Fetch User Profile
    func fetchUserProfile(userId: Int) async {
        isLoading = true
        errorMessage = nil

        async let userTask = profileService.getUserProfile(userId: userId)
        async let preferencesTask = profileService.getUserPreferences(userId: userId)
        async let languagesTask = profileService.getUserLanguages(userId: userId)
        async let badgesTask = profileService.getUserBadges(userId: userId)
        async let reviewsTask = reviewService.getUserReviews(userId: userId)
        async let statsTask = reviewService.getUserReviewStats(userId: userId)

        do {
            user = try await userTask
            preferences = try await preferencesTask
            languages = try await languagesTask
            badges = try await badgesTask
            reviews = try await reviewsTask
            reviewStats = try await statsTask
        } catch {
            errorMessage = error.localizedDescription
        }

        isLoading = false
    }

    // MARK: - Upload Profile Photo
    func uploadProfilePhoto(imageData: Data) async -> Bool {
        do {
            let filename = try await profileService.uploadProfilePhoto(imageData: imageData)
            // Update user profile with new photo
            user?.profilePhoto = filename
            return true
        } catch {
            errorMessage = error.localizedDescription
            return false
        }
    }
}
