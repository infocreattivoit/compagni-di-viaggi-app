//
//  ChatDetailView.swift
//  Compagni di Viaggi
//
//  Chat Detail Screen
//

import SwiftUI

struct ChatDetailView: View {
    @StateObject private var viewModel = ChatViewModel()
    @State private var messageText = ""

    let groupId: Int

    var body: some View {
        VStack(spacing: 0) {
            // Messages
            ScrollViewReader { proxy in
                ScrollView {
                    LazyVStack(spacing: AppSpacing.xs) {
                        ForEach(viewModel.messages) { message in
                            MessageBubble(
                                message: message,
                                isOwnMessage: isOwnMessage(message)
                            )
                            .id(message.id)
                        }
                    }
                    .padding(AppSpacing.padding)
                }
                .onChange(of: viewModel.messages.count) { _ in
                    if let lastMessage = viewModel.messages.last {
                        withAnimation {
                            proxy.scrollTo(lastMessage.id, anchor: .bottom)
                        }
                    }
                }
            }

            // Input Area
            HStack(spacing: AppSpacing.xs) {
                TextField("Scrivi un messaggio...", text: $messageText, axis: .vertical)
                    .textFieldStyle(.plain)
                    .padding(AppSpacing.xs)
                    .background(AppColors.backgroundSecondary)
                    .cornerRadius(AppSpacing.radiusSmall)
                    .lineLimit(1...5)

                Button {
                    sendMessage()
                } label: {
                    Image(systemName: "arrow.up.circle.fill")
                        .font(.system(size: 32))
                        .foregroundColor(messageText.isEmpty ? AppColors.textSecondary : AppColors.primary)
                }
                .disabled(messageText.isEmpty)
            }
            .padding(AppSpacing.padding)
            .background(Color.white)
        }
        .navigationTitle("Chat")
        .navigationBarTitleDisplayMode(.inline)
        .task {
            await viewModel.fetchMessages(groupId: groupId)
            viewModel.startPolling(groupId: groupId)
        }
        .onDisappear {
            viewModel.stopPolling()
        }
    }

    private func isOwnMessage(_ message: ChatMessage) -> Bool {
        guard let currentUserId = UserDefaultsManager.shared.getCurrentUser()?.id else {
            return false
        }
        return message.senderId == currentUserId
    }

    private func sendMessage() {
        let text = messageText.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !text.isEmpty else { return }

        Task {
            await viewModel.sendMessage(groupId: groupId, text: text)
        }

        messageText = ""
    }
}

// MARK: - Message Bubble
struct MessageBubble: View {
    let message: ChatMessage
    let isOwnMessage: Bool

    var body: some View {
        HStack {
            if isOwnMessage {
                Spacer(minLength: 60)
            }

            VStack(alignment: isOwnMessage ? .trailing : .leading, spacing: 4) {
                if !isOwnMessage {
                    Text(message.senderName)
                        .font(AppTypography.smallBold)
                        .foregroundColor(AppColors.textSecondary)
                }

                Text(message.message)
                    .font(AppTypography.body)
                    .foregroundColor(isOwnMessage ? .white : AppColors.textPrimary)
                    .padding(AppSpacing.xs)
                    .background(isOwnMessage ? AppColors.primary : AppColors.backgroundSecondary)
                    .cornerRadius(AppSpacing.radiusSmall)

                Text(message.timeString)
                    .font(AppTypography.small)
                    .foregroundColor(AppColors.textTertiary)
            }

            if !isOwnMessage {
                Spacer(minLength: 60)
            }
        }
    }
}

// MARK: - Preview
struct ChatDetailView_Previews: PreviewProvider {
    static var previews: some View {
        NavigationView {
            ChatDetailView(groupId: 1)
        }
    }
}
