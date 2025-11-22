//
//  ChatListView.swift
//  Compagni di Viaggi
//
//  Chat List Screen
//

import SwiftUI

struct ChatListView: View {
    @StateObject private var viewModel = ChatViewModel()

    var body: some View {
        NavigationView {
            Group {
                if viewModel.chatGroups.isEmpty {
                    VStack(spacing: AppSpacing.sm) {
                        Image(systemName: "message.fill")
                            .font(.system(size: 60))
                            .foregroundColor(AppColors.textSecondary)

                        Text("Nessuna chat disponibile")
                            .font(AppTypography.body)
                            .foregroundColor(AppColors.textSecondary)

                        Text("Partecipa a un viaggio per iniziare a chattare")
                            .font(AppTypography.caption)
                            .foregroundColor(AppColors.textTertiary)
                            .multilineTextAlignment(.center)
                    }
                    .padding(AppSpacing.padding)
                } else {
                    List(viewModel.chatGroups) { group in
                        NavigationLink(destination: ChatDetailView(groupId: group.id)) {
                            ChatGroupRow(group: group)
                        }
                    }
                    .listStyle(.plain)
                }
            }
            .navigationTitle("Chat")
            .task {
                await viewModel.fetchChatGroups()
                await viewModel.fetchUnreadCount()
            }
            .refreshable {
                await viewModel.fetchChatGroups()
            }
            .overlay {
                if viewModel.isLoading {
                    LoadingView()
                }
            }
        }
    }
}

// MARK: - Chat Group Row
struct ChatGroupRow: View {
    let group: ChatGroup

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text(group.groupName)
                    .font(AppTypography.bodyBold)
                    .foregroundColor(AppColors.textPrimary)

                Spacer()

                if let unread = group.unreadCount, unread > 0 {
                    Text("\(unread)")
                        .font(AppTypography.small)
                        .foregroundColor(.white)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 4)
                        .background(AppColors.primary)
                        .cornerRadius(AppSpacing.radiusRound)
                }
            }

            if let lastMessage = group.lastMessage {
                Text(lastMessage)
                    .font(AppTypography.caption)
                    .foregroundColor(AppColors.textSecondary)
                    .lineLimit(1)
            }

            if let lastMessageAt = group.lastMessageAt {
                Text(lastMessageAt.formatted(date: .abbreviated, time: .shortened))
                    .font(AppTypography.small)
                    .foregroundColor(AppColors.textTertiary)
            }
        }
        .padding(.vertical, 4)
    }
}

// MARK: - Preview
struct ChatListView_Previews: PreviewProvider {
    static var previews: some View {
        ChatListView()
    }
}
