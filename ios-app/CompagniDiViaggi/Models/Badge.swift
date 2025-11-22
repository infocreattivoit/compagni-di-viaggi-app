//
//  Badge.swift
//  Compagni di Viaggi
//
//  Badge Models
//

import Foundation

// MARK: - Badge
struct Badge: Codable, Identifiable {
    let id: Int
    let userId: Int
    let badgeType: BadgeType
    let badgeName: String
    var badgeIcon: String?
    let earnedAt: Date

    enum CodingKeys: String, CodingKey {
        case id
        case userId = "user_id"
        case badgeType = "badge_type"
        case badgeName = "badge_name"
        case badgeIcon = "badge_icon"
        case earnedAt = "earned_at"
    }
}

// MARK: - Badge Type
enum BadgeType: String, Codable, CaseIterable {
    case earlyAdopter = "early_adopter"
    case travelMaster = "travel_master"
    case verified = "verified"
    case socialButterfly = "social_butterfly"
    case explorer = "explorer"
    case organizer = "organizer"

    var displayName: String {
        switch self {
        case .earlyAdopter: return "Early Adopter"
        case .travelMaster: return "Travel Master"
        case .verified: return "Verificato"
        case .socialButterfly: return "Social Butterfly"
        case .explorer: return "Esploratore"
        case .organizer: return "Organizzatore"
        }
    }

    var icon: String {
        switch self {
        case .earlyAdopter: return "🌟"
        case .travelMaster: return "🎒"
        case .verified: return "✓"
        case .socialButterfly: return "🦋"
        case .explorer: return "🗺️"
        case .organizer: return "📋"
        }
    }

    var description: String {
        switch self {
        case .earlyAdopter: return "Benvenuto nella community!"
        case .travelMaster: return "Hai completato 10+ viaggi"
        case .verified: return "Profilo verificato"
        case .socialButterfly: return "Hai inviato 50+ messaggi"
        case .explorer: return "Hai visitato 5+ paesi"
        case .organizer: return "Hai organizzato 5+ viaggi"
        }
    }
}
