//
//  CompagniDiViaggiApp.swift
//  Compagni di Viaggi
//
//  Main App Entry Point
//

import SwiftUI

@main
struct CompagniDiViaggiApp: App {
    @StateObject private var authViewModel = AuthViewModel()

    var body: some Scene {
        WindowGroup {
            if authViewModel.isAuthenticated {
                MainTabView()
                    .environmentObject(authViewModel)
            } else {
                LoginView()
                    .environmentObject(authViewModel)
            }
        }
    }
}

// MARK: - Main Tab View
struct MainTabView: View {
    @EnvironmentObject var authViewModel: AuthViewModel
    @StateObject private var chatViewModel = ChatViewModel()

    var body: some View {
        TabView {
            DashboardView()
                .tabItem {
                    Label("Dashboard", systemImage: "house.fill")
                }

            TravelListView()
                .tabItem {
                    Label("Viaggi", systemImage: "airplane")
                }

            ChatListView()
                .tabItem {
                    Label("Chat", systemImage: "message.fill")
                }
                .badge(chatViewModel.unreadCount)
                .environmentObject(chatViewModel)

            ProfileView()
                .tabItem {
                    Label("Profilo", systemImage: "person.fill")
                }
        }
        .accentColor(AppColors.primary)
    }
}
