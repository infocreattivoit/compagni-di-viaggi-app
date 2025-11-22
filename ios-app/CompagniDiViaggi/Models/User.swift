//
//  User.swift
//  Compagni di Viaggi
//
//  User Model
//

import Foundation

// MARK: - User
struct User: Codable, Identifiable {
    let id: Int
    let email: String
    let username: String
    let firstName: String
    let lastName: String
    var bio: String?
    var profilePhoto: String?
    var isVerified: Bool
    var dateOfBirth: Date?
    var gender: Gender?
    var city: String?
    var country: String?
    var reputationScore: Double
    var totalTrips: Int
    let createdAt: Date
    var lastLogin: Date?
    var isActive: Bool

    var fullName: String {
        "\(firstName) \(lastName)"
    }

    var displayName: String {
        "\(firstName) \(String(lastName.prefix(1)))."
    }

    var initials: String {
        let first = String(firstName.prefix(1))
        let last = String(lastName.prefix(1))
        return "\(first)\(last)".uppercased()
    }

    enum CodingKeys: String, CodingKey {
        case id, email, username, bio, city, country
        case firstName = "first_name"
        case lastName = "last_name"
        case profilePhoto = "profile_photo"
        case isVerified = "is_verified"
        case dateOfBirth = "date_of_birth"
        case gender
        case reputationScore = "reputation_score"
        case totalTrips = "total_trips"
        case createdAt = "created_at"
        case lastLogin = "last_login"
        case isActive = "is_active"
    }
}

// MARK: - Gender
enum Gender: String, Codable, CaseIterable {
    case male = "male"
    case female = "female"
    case other = "other"
    case preferNotToSay = "prefer_not_to_say"

    var displayName: String {
        switch self {
        case .male: return "Uomo"
        case .female: return "Donna"
        case .other: return "Altro"
        case .preferNotToSay: return "Preferisco non dirlo"
        }
    }
}

// MARK: - User Preferences
struct UserPreference: Codable, Identifiable {
    let id: Int
    let userId: Int
    let travelStyle: TravelStyle
    var accommodationType: AccommodationType?
    var foodPreference: FoodPreference?
    var budgetLevel: BudgetLevel
    var smoking: Bool
    var pets: Bool

    enum CodingKeys: String, CodingKey {
        case id
        case userId = "user_id"
        case travelStyle = "travel_style"
        case accommodationType = "accommodation_type"
        case foodPreference = "food_preference"
        case budgetLevel = "budget_level"
        case smoking, pets
    }
}

// MARK: - User Language
struct UserLanguage: Codable, Identifiable {
    let id: Int
    let userId: Int
    let languageCode: String
    let languageName: String
    let proficiency: LanguageProficiency

    enum CodingKeys: String, CodingKey {
        case id
        case userId = "user_id"
        case languageCode = "language_code"
        case languageName = "language_name"
        case proficiency
    }
}

// MARK: - Language Proficiency
enum LanguageProficiency: String, Codable, CaseIterable {
    case basic = "basic"
    case intermediate = "intermediate"
    case fluent = "fluent"
    case native = "native"

    var displayName: String {
        switch self {
        case .basic: return "Base"
        case .intermediate: return "Intermedio"
        case .fluent: return "Fluente"
        case .native: return "Madrelingua"
        }
    }
}

// MARK: - Food Preference
enum FoodPreference: String, Codable, CaseIterable {
    case vegan = "vegan"
    case vegetarian = "vegetarian"
    case omnivore = "omnivore"
    case halal = "halal"
    case kosher = "kosher"

    var displayName: String {
        switch self {
        case .vegan: return "Vegano"
        case .vegetarian: return "Vegetariano"
        case .omnivore: return "Onnivoro"
        case .halal: return "Halal"
        case .kosher: return "Kosher"
        }
    }
}

// MARK: - Accommodation Type
enum AccommodationType: String, Codable, CaseIterable {
    case hostel = "hostel"
    case hotel = "hotel"
    case camper = "camper"
    case airbnb = "airbnb"

    var displayName: String {
        switch self {
        case .hostel: return "Ostello"
        case .hotel: return "Hotel"
        case .camper: return "Camper"
        case .airbnb: return "Airbnb"
        }
    }
}

// MARK: - Auth Request/Response
struct LoginRequest: Codable {
    let email: String
    let password: String
}

struct RegisterRequest: Codable {
    let email: String
    let password: String
    let passwordConfirm: String
    let username: String
    let firstName: String
    let lastName: String
    let dateOfBirth: String
    let gender: String
    let city: String?
    let country: String?

    enum CodingKeys: String, CodingKey {
        case email, password, username, gender, city, country
        case passwordConfirm = "password_confirm"
        case firstName = "first_name"
        case lastName = "last_name"
        case dateOfBirth = "date_of_birth"
    }
}

struct AuthResponse: Codable {
    let user: User
    let accessToken: String
    let refreshToken: String

    enum CodingKeys: String, CodingKey {
        case user
        case accessToken = "access_token"
        case refreshToken = "refresh_token"
    }
}
