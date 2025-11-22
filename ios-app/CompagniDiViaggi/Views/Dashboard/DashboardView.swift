//
//  DashboardView.swift
//  Compagni di Viaggi
//
//  Dashboard Screen
//

import SwiftUI

struct DashboardView: View {
    @EnvironmentObject var authViewModel: AuthViewModel
    @StateObject private var viewModel = DashboardViewModel()

    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: AppSpacing.lg) {
                    // Header
                    if let user = authViewModel.currentUser {
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Benvenuto, \(user.firstName)! 👋")
                                .font(AppTypography.h2)

                            HStack(spacing: 16) {
                                Label("\(String(format: "%.1f", user.reputationScore)) ⭐", systemImage: "star.fill")
                                Label("\(user.totalTrips) viaggi", systemImage: "airplane")
                            }
                            .font(AppTypography.caption)
                            .foregroundColor(AppColors.textSecondary)
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(AppSpacing.padding)
                    }

                    // Pending Reviews
                    if !viewModel.pendingReviews.isEmpty {
                        VStack(alignment: .leading, spacing: AppSpacing.xs) {
                            Text("Recensioni da completare (\(viewModel.pendingReviews.count))")
                                .font(AppTypography.h3)
                                .padding(.horizontal, AppSpacing.padding)

                            ScrollView(.horizontal, showsIndicators: false) {
                                HStack(spacing: AppSpacing.xs) {
                                    ForEach(viewModel.pendingReviews) { review in
                                        PendingReviewCard(review: review)
                                    }
                                }
                                .padding(.horizontal, AppSpacing.padding)
                            }
                        }
                    }

                    // My Travels
                    TravelSection(
                        title: "I Miei Viaggi",
                        travels: viewModel.myTravels,
                        emptyMessage: "Non hai ancora creato nessun viaggio"
                    )

                    // Joined Travels
                    TravelSection(
                        title: "Viaggi a cui Partecipo",
                        travels: viewModel.joinedTravels,
                        emptyMessage: "Non partecipi ancora a nessun viaggio"
                    )

                    // Recommended
                    TravelSection(
                        title: "Consigliati per Te",
                        travels: viewModel.recommendedTravels,
                        emptyMessage: ""
                    )
                }
                .padding(.vertical, AppSpacing.xs)
            }
            .navigationTitle("Dashboard")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        Task {
                            await authViewModel.logout()
                        }
                    } label: {
                        Image(systemName: "arrow.right.square")
                    }
                }
            }
            .task {
                await viewModel.fetchDashboardData()
                await viewModel.fetchRecommendedTravels()
            }
            .refreshable {
                await viewModel.fetchDashboardData()
            }
        }
    }
}

// MARK: - Travel Section
struct TravelSection: View {
    let title: String
    let travels: [TravelPost]
    let emptyMessage: String

    var body: some View {
        VStack(alignment: .leading, spacing: AppSpacing.xs) {
            Text(title)
                .font(AppTypography.h3)
                .padding(.horizontal, AppSpacing.padding)

            if travels.isEmpty {
                if !emptyMessage.isEmpty {
                    Text(emptyMessage)
                        .font(AppTypography.caption)
                        .foregroundColor(AppColors.textSecondary)
                        .padding(AppSpacing.padding)
                }
            } else {
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: AppSpacing.xs) {
                        ForEach(travels) { travel in
                            NavigationLink(destination: TravelDetailView(travelId: travel.id)) {
                                TravelCardCompact(travel: travel)
                            }
                        }
                    }
                    .padding(.horizontal, AppSpacing.padding)
                }
            }
        }
    }
}

// MARK: - Compact Travel Card
struct TravelCardCompact: View {
    let travel: TravelPost

    var body: some View {
        VStack(alignment: .leading, spacing: AppSpacing.xs) {
            // Cover Image or Gradient
            ZStack(alignment: .topTrailing) {
                AppColors.gradient
                    .frame(height: 120)

                Text(travel.travelType.emoji)
                    .font(.system(size: 32))
                    .padding(8)
            }
            .cornerRadius(AppSpacing.radiusSmall)

            VStack(alignment: .leading, spacing: 4) {
                Text(travel.title)
                    .font(AppTypography.bodyBold)
                    .foregroundColor(AppColors.textPrimary)
                    .lineLimit(2)

                Text("📍 \(travel.destination)")
                    .font(AppTypography.small)
                    .foregroundColor(AppColors.textSecondary)

                Text("\(travel.availableSpots) posti liberi")
                    .font(AppTypography.small)
                    .foregroundColor(AppColors.primary)
            }
            .padding(.horizontal, 8)
            .padding(.bottom, 8)
        }
        .frame(width: 200)
        .background(Color.white)
        .cornerRadius(AppSpacing.radiusMedium)
        .shadow(color: .black.opacity(0.1), radius: 4, x: 0, y: 2)
    }
}

// MARK: - Pending Review Card
struct PendingReviewCard: View {
    let review: PendingReview

    var body: some View {
        VStack(spacing: AppSpacing.xs) {
            Text(review.travelTitle)
                .font(AppTypography.captionBold)
                .lineLimit(1)

            Text(review.userName)
                .font(AppTypography.caption)
                .foregroundColor(AppColors.textSecondary)

            NavigationLink(destination: Text("Review Form")) {
                Text("Recensisci")
                    .font(AppTypography.smallBold)
                    .foregroundColor(.white)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 6)
                    .background(AppColors.primary)
                    .cornerRadius(AppSpacing.radiusSmall)
            }
        }
        .padding(AppSpacing.xs)
        .frame(width: 150)
        .background(AppColors.backgroundSecondary)
        .cornerRadius(AppSpacing.radiusSmall)
    }
}

// MARK: - Preview
struct DashboardView_Previews: PreviewProvider {
    static var previews: some View {
        DashboardView()
            .environmentObject(AuthViewModel())
    }
}
