//
//  ChatViewModel.swift
//  Compagni di Viaggi
//
//  Chat ViewModel
//

import Foundation
import SwiftUI

@MainActor
class ChatViewModel: ObservableObject {
    @Published var chatGroups: [ChatGroup] = []
    @Published var messages: [ChatMessage] = []
    @Published var isLoading = false
    @Published var errorMessage: String?
    @Published var unreadCount = 0

    private let chatService = ChatService.shared
    private var pollingTimer: Timer?

    // MARK: - Fetch Chat Groups
    func fetchChatGroups() async {
        isLoading = true
        errorMessage = nil

        do {
            chatGroups = try await chatService.getChatGroups()
        } catch {
            errorMessage = error.localizedDescription
        }

        isLoading = false
    }

    // MARK: - Fetch Messages
    func fetchMessages(groupId: Int) async {
        do {
            messages = try await chatService.getMessages(groupId: groupId)
            // Mark as read
            try await chatService.markAsRead(groupId: groupId)
            await fetchUnreadCount()
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    // MARK: - Send Message
    func sendMessage(groupId: Int, text: String) async {
        guard !text.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else { return }

        do {
            try await chatService.sendMessage(groupId: groupId, message: text)
            // Fetch new messages to update UI
            await fetchMessages(groupId: groupId)
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    // MARK: - Start Polling for New Messages
    func startPolling(groupId: Int) {
        stopPolling()

        pollingTimer = Timer.scheduledTimer(withTimeInterval: AppConfig.chatPollingInterval, repeats: true) { [weak self] _ in
            Task {
                await self?.pollNewMessages(groupId: groupId)
            }
        }
    }

    // MARK: - Stop Polling
    func stopPolling() {
        pollingTimer?.invalidate()
        pollingTimer = nil
    }

    // MARK: - Poll New Messages
    private func pollNewMessages(groupId: Int) async {
        guard let lastMessageId = messages.last?.id else { return }

        do {
            let newMessages = try await chatService.getNewMessages(
                groupId: groupId,
                lastMessageId: lastMessageId
            )

            if !newMessages.isEmpty {
                messages.append(contentsOf: newMessages)
            }
        } catch {
            // Silent fail for polling
        }
    }

    // MARK: - Fetch Unread Count
    func fetchUnreadCount() async {
        do {
            unreadCount = try await chatService.getUnreadCount()
        } catch {
            // Silent fail
        }
    }

    // MARK: - Cleanup
    func cleanup() {
        stopPolling()
    }
}
