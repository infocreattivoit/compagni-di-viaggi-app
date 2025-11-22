//
//  ChatService.swift
//  Compagni di Viaggi
//
//  Chat Service
//

import Foundation

class ChatService {
    static let shared = ChatService()
    private let apiClient = APIClient.shared

    private init() {}

    // MARK: - Get Chat Groups
    func getChatGroups() async throws -> [ChatGroup] {
        return try await apiClient.request(
            endpoint: "/chat/groups",
            method: .get
        )
    }

    // MARK: - Get Chat Group by ID
    func getChatGroup(id: Int) async throws -> ChatGroup {
        return try await apiClient.request(
            endpoint: "/chat/groups/\(id)",
            method: .get
        )
    }

    // MARK: - Get Messages
    func getMessages(groupId: Int, limit: Int = 50) async throws -> [ChatMessage] {
        return try await apiClient.request(
            endpoint: "/chat/groups/\(groupId)/messages",
            method: .get,
            parameters: ["limit": "\(limit)"]
        )
    }

    // MARK: - Send Message
    func sendMessage(groupId: Int, message: String) async throws {
        let request = SendMessageRequest(chatGroupId: groupId, message: message)
        let _: APIResponse<String> = try await apiClient.request(
            endpoint: "/chat/groups/\(groupId)/messages",
            method: .post,
            body: request
        )
    }

    // MARK: - Get New Messages (Polling)
    func getNewMessages(groupId: Int, lastMessageId: Int) async throws -> [ChatMessage] {
        let response: NewMessagesResponse = try await apiClient.request(
            endpoint: "/chat/groups/\(groupId)/messages",
            method: .get,
            parameters: [
                "last_message_id": "\(lastMessageId)"
            ]
        )
        return response.messages
    }

    // MARK: - Mark as Read
    func markAsRead(groupId: Int) async throws {
        let _: APIResponse<String> = try await apiClient.request(
            endpoint: "/chat/groups/\(groupId)/mark-read",
            method: .put
        )
    }

    // MARK: - Get Unread Count
    func getUnreadCount() async throws -> Int {
        struct UnreadResponse: Codable {
            let count: Int
        }

        let response: UnreadResponse = try await apiClient.request(
            endpoint: "/chat/unread-count",
            method: .get
        )
        return response.count
    }

    // MARK: - Get Chat Members
    func getChatMembers(groupId: Int) async throws -> [ChatGroupMember] {
        return try await apiClient.request(
            endpoint: "/chat/groups/\(groupId)/members",
            method: .get
        )
    }
}
