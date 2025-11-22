//
//  TravelPost.swift
//  Compagni di Viaggi
//
//  Travel Post Model
//

import Foundation

// MARK: - Travel Post
struct TravelPost: Codable, Identifiable {
    let id: Int
    let creatorId: Int
    var title: String
    var description: String
    var destination: String
    var country: String
    var startDate: Date
    var endDate: Date
    var travelType: TravelStyle
    var budgetLevel: BudgetLevel
    var estimatedCost: Double?
    var maxParticipants: Int
    var currentParticipants: Int
    var accommodationType: AccommodationType?
    var isFlexible: Bool
    var status: TravelStatus
    var coverImage: String?
    let createdAt: Date
    let updatedAt: Date

    // Creator info (joined from users table)
    var creatorFirstName: String?
    var creatorLastName: String?
    var creatorProfilePhoto: String?
    var creatorReputationScore: Double?

    var availableSpots: Int {
        max(0, maxParticipants - currentParticipants)
    }

    var isFull: Bool {
        currentParticipants >= maxParticipants
    }

    var durationDays: Int {
        Calendar.current.dateComponents([.day], from: startDate, to: endDate).day ?? 0
    }

    enum CodingKeys: String, CodingKey {
        case id
        case creatorId = "creator_id"
        case title, description, destination, country
        case startDate = "start_date"
        case endDate = "end_date"
        case travelType = "travel_type"
        case budgetLevel = "budget_level"
        case estimatedCost = "estimated_cost"
        case maxParticipants = "max_participants"
        case currentParticipants = "current_participants"
        case accommodationType = "accommodation_type"
        case isFlexible = "is_flexible"
        case status
        case coverImage = "cover_image"
        case createdAt = "created_at"
        case updatedAt = "updated_at"
        case creatorFirstName = "first_name"
        case creatorLastName = "last_name"
        case creatorProfilePhoto = "profile_photo"
        case creatorReputationScore = "reputation_score"
    }
}

// MARK: - Travel Style
enum TravelStyle: String, Codable, CaseIterable {
    case avventura = "avventura"
    case mare = "mare"
    case citta = "città"
    case smartWorking = "smart-working"
    case relax = "relax"
    case party = "party"
    case cultura = "cultura"
    case natura = "natura"

    var displayName: String {
        switch self {
        case .avventura: return "Avventura"
        case .mare: return "Mare"
        case .citta: return "Città"
        case .smartWorking: return "Smart Working"
        case .relax: return "Relax"
        case .party: return "Party"
        case .cultura: return "Cultura"
        case .natura: return "Natura"
        }
    }

    var emoji: String {
        switch self {
        case .avventura: return "🏔️"
        case .mare: return "🏖️"
        case .citta: return "🏙️"
        case .smartWorking: return "💼"
        case .relax: return "🧘"
        case .party: return "🎉"
        case .cultura: return "🏛️"
        case .natura: return "🌿"
        }
    }
}

// MARK: - Budget Level
enum BudgetLevel: String, Codable, CaseIterable {
    case low = "low"
    case medium = "medium"
    case high = "high"

    var displayName: String {
        switch self {
        case .low: return "Economico"
        case .medium: return "Medio"
        case .high: return "Alto"
        }
    }

    var emoji: String {
        switch self {
        case .low: return "💵"
        case .medium: return "💵💵"
        case .high: return "💵💵💵"
        }
    }
}

// MARK: - Travel Status
enum TravelStatus: String, Codable, CaseIterable {
    case planning = "planning"
    case confirmed = "confirmed"
    case inProgress = "in_progress"
    case completed = "completed"
    case cancelled = "cancelled"

    var displayName: String {
        switch self {
        case .planning: return "In Pianificazione"
        case .confirmed: return "Confermato"
        case .inProgress: return "In Corso"
        case .completed: return "Completato"
        case .cancelled: return "Annullato"
        }
    }

    var color: String {
        switch self {
        case .planning: return "blue"
        case .confirmed: return "green"
        case .inProgress: return "orange"
        case .completed: return "gray"
        case .cancelled: return "red"
        }
    }
}

// MARK: - Travel Participant
struct TravelParticipant: Codable, Identifiable {
    let id: Int
    let travelPostId: Int
    let userId: Int
    var status: ParticipantStatus
    var joinMessage: String?
    let joinedAt: Date
    let updatedAt: Date

    // User info (joined)
    var userFirstName: String?
    var userLastName: String?
    var userProfilePhoto: String?
    var userReputationScore: Double?

    enum CodingKeys: String, CodingKey {
        case id
        case travelPostId = "travel_post_id"
        case userId = "user_id"
        case status
        case joinMessage = "join_message"
        case joinedAt = "joined_at"
        case updatedAt = "updated_at"
        case userFirstName = "first_name"
        case userLastName = "last_name"
        case userProfilePhoto = "profile_photo"
        case userReputationScore = "reputation_score"
    }
}

// MARK: - Participant Status
enum ParticipantStatus: String, Codable {
    case pending = "pending"
    case accepted = "accepted"
    case rejected = "rejected"
    case left = "left"

    var displayName: String {
        switch self {
        case .pending: return "In Attesa"
        case .accepted: return "Accettato"
        case .rejected: return "Rifiutato"
        case .left: return "Abbandonato"
        }
    }
}

// MARK: - Create Travel Request
struct CreateTravelRequest: Codable {
    let title: String
    let description: String
    let destination: String
    let country: String
    let startDate: String
    let endDate: String
    let travelType: String
    let budgetLevel: String
    let estimatedCost: Double?
    let maxParticipants: Int
    let accommodationType: String?
    let isFlexible: Bool

    enum CodingKeys: String, CodingKey {
        case title, description, destination, country
        case startDate = "start_date"
        case endDate = "end_date"
        case travelType = "travel_type"
        case budgetLevel = "budget_level"
        case estimatedCost = "estimated_cost"
        case maxParticipants = "max_participants"
        case accommodationType = "accommodation_type"
        case isFlexible = "is_flexible"
    }
}

// MARK: - Join Travel Request
struct JoinTravelRequest: Codable {
    let message: String?

    enum CodingKeys: String, CodingKey {
        case message = "join_message"
    }
}
