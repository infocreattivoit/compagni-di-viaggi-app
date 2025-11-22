//
//  ReviewService.swift
//  Compagni di Viaggi
//
//  Review Service
//

import Foundation

class ReviewService {
    static let shared = ReviewService()
    private let apiClient = APIClient.shared

    private init() {}

    // MARK: - Get Pending Reviews
    func getPendingReviews() async throws -> [PendingReview] {
        return try await apiClient.request(
            endpoint: "/reviews/pending",
            method: .get
        )
    }

    // MARK: - Get User Reviews
    func getUserReviews(userId: Int) async throws -> [Review] {
        return try await apiClient.request(
            endpoint: "/reviews/users/\(userId)",
            method: .get
        )
    }

    // MARK: - Get User Review Stats
    func getUserReviewStats(userId: Int) async throws -> ReviewStats {
        return try await apiClient.request(
            endpoint: "/reviews/users/\(userId)/stats",
            method: .get
        )
    }

    // MARK: - Create Review
    func createReview(request: CreateReviewRequest) async throws {
        let _: APIResponse<String> = try await apiClient.request(
            endpoint: "/reviews",
            method: .post,
            body: request
        )
    }
}
