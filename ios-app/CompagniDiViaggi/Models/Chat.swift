//
//  Chat.swift
//  Compagni di Viaggi
//
//  Chat Models
//

import Foundation

// MARK: - Chat Group
struct ChatGroup: Codable, Identifiable {
    let id: Int
    let travelPostId: Int?
    let groupName: String
    let createdBy: Int
    let createdAt: Date
    let updatedAt: Date
    var isActive: Bool

    // Additional info (joined)
    var travelTitle: String?
    var lastMessage: String?
    var lastMessageAt: Date?
    var unreadCount: Int?
    var memberCount: Int?

    enum CodingKeys: String, CodingKey {
        case id
        case travelPostId = "travel_post_id"
        case groupName = "group_name"
        case createdBy = "created_by"
        case createdAt = "created_at"
        case updatedAt = "updated_at"
        case isActive = "is_active"
        case travelTitle = "travel_title"
        case lastMessage = "last_message"
        case lastMessageAt = "last_message_at"
        case unreadCount = "unread_count"
        case memberCount = "member_count"
    }
}

// MARK: - Chat Message
struct ChatMessage: Codable, Identifiable {
    let id: Int
    let chatGroupId: Int
    let senderId: Int
    let message: String
    let createdAt: Date
    var isRead: Bool

    // Sender info (joined)
    var senderFirstName: String?
    var senderLastName: String?
    var senderProfilePhoto: String?

    var senderName: String {
        if let first = senderFirstName, let last = senderLastName {
            return "\(first) \(last)"
        }
        return "Utente"
    }

    var timeString: String {
        let formatter = DateFormatter()
        formatter.timeStyle = .short
        return formatter.string(from: createdAt)
    }

    enum CodingKeys: String, CodingKey {
        case id
        case chatGroupId = "chat_group_id"
        case senderId = "sender_id"
        case message
        case createdAt = "created_at"
        case isRead = "is_read"
        case senderFirstName = "first_name"
        case senderLastName = "last_name"
        case senderProfilePhoto = "profile_photo"
    }
}

// MARK: - Chat Group Member
struct ChatGroupMember: Codable, Identifiable {
    let id: Int
    let chatGroupId: Int
    let userId: Int
    let joinedAt: Date
    var isAdmin: Bool

    // User info (joined)
    var userFirstName: String?
    var userLastName: String?
    var userProfilePhoto: String?

    enum CodingKeys: String, CodingKey {
        case id
        case chatGroupId = "chat_group_id"
        case userId = "user_id"
        case joinedAt = "joined_at"
        case isAdmin = "is_admin"
        case userFirstName = "first_name"
        case userLastName = "last_name"
        case userProfilePhoto = "profile_photo"
    }
}

// MARK: - Send Message Request
struct SendMessageRequest: Codable {
    let chatGroupId: Int
    let message: String

    enum CodingKeys: String, CodingKey {
        case chatGroupId = "chat_group_id"
        case message
    }
}

// MARK: - New Messages Response
struct NewMessagesResponse: Codable {
    let success: Bool
    let messages: [ChatMessage]
}
