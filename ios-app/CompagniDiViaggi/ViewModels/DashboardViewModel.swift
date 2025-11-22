//
//  DashboardViewModel.swift
//  Compagni di Viaggi
//
//  Dashboard ViewModel
//

import Foundation
import SwiftUI

@MainActor
class DashboardViewModel: ObservableObject {
    @Published var myTravels: [TravelPost] = []
    @Published var joinedTravels: [TravelPost] = []
    @Published var recommendedTravels: [TravelPost] = []
    @Published var pendingReviews: [PendingReview] = []
    @Published var isLoading = false
    @Published var errorMessage: String?

    private let travelService = TravelService.shared
    private let reviewService = ReviewService.shared

    // MARK: - Fetch Dashboard Data
    func fetchDashboardData() async {
        isLoading = true
        errorMessage = nil

        async let myTravelsTask = travelService.getMyTravels()
        async let joinedTravelsTask = travelService.getJoinedTravels()
        async let pendingReviewsTask = reviewService.getPendingReviews()

        do {
            myTravels = try await myTravelsTask
            joinedTravels = try await joinedTravelsTask
            pendingReviews = try await pendingReviewsTask
        } catch {
            errorMessage = error.localizedDescription
        }

        isLoading = false
    }

    // MARK: - Fetch Recommended Travels
    func fetchRecommendedTravels() async {
        // Based on user preferences
        // For now, just fetch recent travels
        do {
            let response = try await travelService.getTravels(page: 1, filters: ["available_spots": "true"])
            recommendedTravels = Array(response.data.prefix(6))
        } catch {
            // Silent fail
        }
    }
}
