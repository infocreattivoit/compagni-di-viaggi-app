//
//  ProfileView.swift
//  Compagni di Viaggi
//
//  Profile Screen
//

import SwiftUI

struct ProfileView: View {
    @EnvironmentObject var authViewModel: AuthViewModel
    @StateObject private var viewModel = ProfileViewModel()

    var body: some View {
        NavigationView {
            ScrollView {
                if let user = authViewModel.currentUser {
                    VStack(spacing: AppSpacing.lg) {
                        // Header
                        VStack(spacing: AppSpacing.sm) {
                            // Profile Photo
                            if let photo = user.profilePhoto {
                                AsyncImage(url: URL(string: photo)) { image in
                                    image
                                        .resizable()
                                        .scaledToFill()
                                } placeholder: {
                                    Circle()
                                        .fill(AppColors.backgroundSecondary)
                                        .overlay {
                                            Text(user.initials)
                                                .font(AppTypography.h1)
                                                .foregroundColor(AppColors.textSecondary)
                                        }
                                }
                                .frame(width: 120, height: 120)
                                .clipShape(Circle())
                            } else {
                                Circle()
                                    .fill(AppColors.backgroundSecondary)
                                    .frame(width: 120, height: 120)
                                    .overlay {
                                        Text(user.initials)
                                            .font(AppTypography.h1)
                                            .foregroundColor(AppColors.textSecondary)
                                    }
                            }

                            // Name
                            Text(user.fullName)
                                .font(AppTypography.h2)

                            if user.isVerified {
                                HStack {
                                    Text("Verificato")
                                    Image(systemName: "checkmark.seal.fill")
                                }
                                .font(AppTypography.caption)
                                .foregroundColor(AppColors.success)
                            }

                            // Stats
                            HStack(spacing: AppSpacing.lg) {
                                VStack {
                                    Text(String(format: "%.1f", user.reputationScore))
                                        .font(AppTypography.h3)
                                    Text("Rating")
                                        .font(AppTypography.small)
                                        .foregroundColor(AppColors.textSecondary)
                                }

                                Divider()
                                    .frame(height: 40)

                                VStack {
                                    Text("\(user.totalTrips)")
                                        .font(AppTypography.h3)
                                    Text("Viaggi")
                                        .font(AppTypography.small)
                                        .foregroundColor(AppColors.textSecondary)
                                }

                                Divider()
                                    .frame(height: 40)

                                VStack {
                                    Text("\(viewModel.badges.count)")
                                        .font(AppTypography.h3)
                                    Text("Badge")
                                        .font(AppTypography.small)
                                        .foregroundColor(AppColors.textSecondary)
                                }
                            }
                        }

                        Divider()

                        // Bio
                        if let bio = user.bio, !bio.isEmpty {
                            VStack(alignment: .leading, spacing: AppSpacing.xs) {
                                Text("Bio")
                                    .font(AppTypography.h3)

                                Text(bio)
                                    .font(AppTypography.body)
                                    .foregroundColor(AppColors.textSecondary)
                            }
                            .frame(maxWidth: .infinity, alignment: .leading)
                        }

                        // Location
                        if let city = user.city {
                            HStack {
                                Image(systemName: "mappin.circle.fill")
                                Text("\(city), \(user.country ?? "")")
                                    .font(AppTypography.body)
                            }
                            .foregroundColor(AppColors.textSecondary)
                        }

                        // Badges
                        if !viewModel.badges.isEmpty {
                            VStack(alignment: .leading, spacing: AppSpacing.xs) {
                                Text("Badge Ottenuti")
                                    .font(AppTypography.h3)

                                LazyVGrid(columns: [GridItem(.adaptive(minimum: 100))], spacing: AppSpacing.xs) {
                                    ForEach(viewModel.badges) { badge in
                                        VStack(spacing: 4) {
                                            Text(badge.badgeIcon ?? badge.badgeType.icon)
                                                .font(.system(size: 32))

                                            Text(badge.badgeName)
                                                .font(AppTypography.small)
                                                .foregroundColor(AppColors.textSecondary)
                                                .multilineTextAlignment(.center)
                                        }
                                        .padding(AppSpacing.xs)
                                        .frame(maxWidth: .infinity)
                                        .background(AppColors.backgroundSecondary)
                                        .cornerRadius(AppSpacing.radiusSmall)
                                    }
                                }
                            }
                            .frame(maxWidth: .infinity, alignment: .leading)
                        }

                        // Review Stats
                        if let stats = viewModel.reviewStats, stats.totalReviews > 0 {
                            VStack(alignment: .leading, spacing: AppSpacing.sm) {
                                Text("Recensioni (\(stats.totalReviews))")
                                    .font(AppTypography.h3)

                                ReviewStatRow(title: "⏰ Puntualità", score: stats.averagePunctuality)
                                ReviewStatRow(title: "🤝 Spirito di gruppo", score: stats.averageGroupSpirit)
                                ReviewStatRow(title: "🫡 Rispetto", score: stats.averageRespect)
                                ReviewStatRow(title: "🔄 Adattabilità", score: stats.averageAdaptability)
                            }
                            .frame(maxWidth: .infinity, alignment: .leading)
                        }

                        // Logout Button
                        CustomButton(title: "Esci", style: .destructive) {
                            Task {
                                await authViewModel.logout()
                            }
                        }
                        .padding(.top, AppSpacing.lg)
                    }
                    .padding(AppSpacing.padding)
                }
            }
            .navigationTitle("Profilo")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    NavigationLink(destination: Text("Edit Profile")) {
                        Image(systemName: "pencil")
                    }
                }
            }
            .task {
                if let userId = authViewModel.currentUser?.id {
                    await viewModel.fetchUserProfile(userId: userId)
                }
            }
        }
    }
}

// MARK: - Review Stat Row
struct ReviewStatRow: View {
    let title: String
    let score: Double

    var body: some View {
        HStack {
            Text(title)
                .font(AppTypography.body)

            Spacer()

            StarRatingDisplay(rating: score, size: 16)

            Text(String(format: "%.1f", score))
                .font(AppTypography.caption)
                .foregroundColor(AppColors.textSecondary)
        }
    }
}

// MARK: - Preview
struct ProfileView_Previews: PreviewProvider {
    static var previews: some View {
        ProfileView()
            .environmentObject(AuthViewModel())
    }
}
