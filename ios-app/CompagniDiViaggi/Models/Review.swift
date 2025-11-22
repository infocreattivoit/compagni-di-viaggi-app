//
//  Review.swift
//  Compagni di Viaggi
//
//  Review Models
//

import Foundation

// MARK: - Review
struct Review: Codable, Identifiable {
    let id: Int
    let travelPostId: Int
    let reviewerId: Int
    let reviewedId: Int
    let punctualityScore: Int
    let groupSpiritScore: Int
    let respectScore: Int
    let adaptabilityScore: Int
    var comment: String?
    let createdAt: Date
    let updatedAt: Date

    // Reviewer info (joined)
    var reviewerFirstName: String?
    var reviewerLastName: String?
    var reviewerProfilePhoto: String?

    // Travel info (joined)
    var travelTitle: String?

    var averageScore: Double {
        let total = punctualityScore + groupSpiritScore + respectScore + adaptabilityScore
        return Double(total) / 4.0
    }

    var reviewerName: String {
        if let first = reviewerFirstName, let last = reviewerLastName {
            return "\(first) \(last)"
        }
        return "Utente"
    }

    enum CodingKeys: String, CodingKey {
        case id
        case travelPostId = "travel_post_id"
        case reviewerId = "reviewer_id"
        case reviewedId = "reviewed_id"
        case punctualityScore = "punctuality_score"
        case groupSpiritScore = "group_spirit_score"
        case respectScore = "respect_score"
        case adaptabilityScore = "adaptability_score"
        case comment
        case createdAt = "created_at"
        case updatedAt = "updated_at"
        case reviewerFirstName = "first_name"
        case reviewerLastName = "last_name"
        case reviewerProfilePhoto = "profile_photo"
        case travelTitle = "travel_title"
    }
}

// MARK: - Review Stats
struct ReviewStats: Codable {
    let totalReviews: Int
    let averageOverall: Double
    let averagePunctuality: Double
    let averageGroupSpirit: Double
    let averageRespect: Double
    let averageAdaptability: Double

    enum CodingKeys: String, CodingKey {
        case totalReviews = "total_reviews"
        case averageOverall = "average_overall"
        case averagePunctuality = "average_punctuality"
        case averageGroupSpirit = "average_group_spirit"
        case averageRespect = "average_respect"
        case averageAdaptability = "average_adaptability"
    }
}

// MARK: - Pending Review
struct PendingReview: Codable, Identifiable {
    let id: Int
    let travelPostId: Int
    let travelTitle: String
    let userId: Int
    let userFirstName: String
    let userLastName: String
    let userProfilePhoto: String?

    var userName: String {
        "\(userFirstName) \(userLastName)"
    }

    enum CodingKeys: String, CodingKey {
        case id
        case travelPostId = "travel_post_id"
        case travelTitle = "travel_title"
        case userId = "user_id"
        case userFirstName = "first_name"
        case userLastName = "last_name"
        case userProfilePhoto = "profile_photo"
    }
}

// MARK: - Create Review Request
struct CreateReviewRequest: Codable {
    let travelPostId: Int
    let reviewedUserId: Int
    let punctualityScore: Int
    let groupSpiritScore: Int
    let respectScore: Int
    let adaptabilityScore: Int
    let comment: String?

    enum CodingKeys: String, CodingKey {
        case travelPostId = "travel_post_id"
        case reviewedUserId = "reviewed_user_id"
        case punctualityScore = "punctuality_score"
        case groupSpiritScore = "group_spirit_score"
        case respectScore = "respect_score"
        case adaptabilityScore = "adaptability_score"
        case comment
    }
}

// MARK: - Review Criteria
enum ReviewCriteria: String, CaseIterable {
    case punctuality = "Puntualità"
    case groupSpirit = "Spirito di gruppo"
    case respect = "Rispetto degli altri"
    case adaptability = "Capacità di adattamento"

    var emoji: String {
        switch self {
        case .punctuality: return "⏰"
        case .groupSpirit: return "🤝"
        case .respect: return "🫡"
        case .adaptability: return "🔄"
        }
    }
}
