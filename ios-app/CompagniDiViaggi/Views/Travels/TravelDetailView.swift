//
//  TravelDetailView.swift
//  Compagni di Viaggi
//
//  Travel Detail Screen
//

import SwiftUI

struct TravelDetailView: View {
    @StateObject private var viewModel: TravelDetailViewModel
    @State private var showJoinSheet = false
    @State private var joinMessage = ""

    init(travelId: Int) {
        _viewModel = StateObject(wrappedValue: TravelDetailViewModel(travelId: travelId))
    }

    var body: some View {
        ScrollView {
            if let travel = viewModel.travel {
                VStack(alignment: .leading, spacing: AppSpacing.lg) {
                    // Cover Image
                    ZStack(alignment: .topLeading) {
                        AppColors.gradient
                            .frame(height: 250)

                        VStack(alignment: .leading, spacing: 8) {
                            Text(travel.travelType.emoji)
                                .font(.system(size: 48))

                            Text(travel.status.displayName)
                                .font(AppTypography.small)
                                .padding(.horizontal, 8)
                                .padding(.vertical, 4)
                                .background(AppColors.success)
                                .foregroundColor(.white)
                                .cornerRadius(AppSpacing.radiusSmall)
                        }
                        .padding(AppSpacing.sm)
                    }

                    VStack(alignment: .leading, spacing: AppSpacing.sm) {
                        // Title
                        Text(travel.title)
                            .font(AppTypography.h1)

                        // Details
                        VStack(alignment: .leading, spacing: AppSpacing.xs) {
                            Label(travel.destination + ", " + travel.country, systemImage: "mappin.circle.fill")
                            Label("\(travel.startDate.formatted(date: .long, time: .omitted)) - \(travel.endDate.formatted(date: .long, time: .omitted))", systemImage: "calendar")
                            Label("\(travel.currentParticipants)/\(travel.maxParticipants) partecipanti", systemImage: "person.3.fill")
                            Label(travel.budgetLevel.displayName, systemImage: "dollarsign.circle.fill")
                        }
                        .font(AppTypography.caption)
                        .foregroundColor(AppColors.textSecondary)

                        Divider()

                        // Description
                        Text("Descrizione")
                            .font(AppTypography.h3)

                        Text(travel.description)
                            .font(AppTypography.body)
                            .foregroundColor(AppColors.textSecondary)

                        Divider()

                        // Participants
                        Text("Partecipanti (\(viewModel.participants.count))")
                            .font(AppTypography.h3)

                        if !viewModel.participants.isEmpty {
                            ForEach(viewModel.participants) { participant in
                                HStack {
                                    Text(participant.userFirstName ?? "User")
                                        .font(AppTypography.body)

                                    Spacer()

                                    if let score = participant.userReputationScore {
                                        Text("⭐ \(String(format: "%.1f", score))")
                                            .font(AppTypography.small)
                                            .foregroundColor(AppColors.textSecondary)
                                    }
                                }
                                .padding(.vertical, 4)
                            }
                        } else {
                            Text("Nessun partecipante ancora")
                                .font(AppTypography.caption)
                                .foregroundColor(AppColors.textSecondary)
                        }

                        // Pending Requests (Creator only)
                        if viewModel.isCreator && !viewModel.pendingParticipants.isEmpty {
                            Divider()

                            Text("Richieste in Attesa (\(viewModel.pendingParticipants.count))")
                                .font(AppTypography.h3)

                            ForEach(viewModel.pendingParticipants) { participant in
                                VStack(alignment: .leading, spacing: 8) {
                                    Text(participant.userFirstName ?? "User")
                                        .font(AppTypography.bodyBold)

                                    if let message = participant.joinMessage {
                                        Text(message)
                                            .font(AppTypography.caption)
                                            .foregroundColor(AppColors.textSecondary)
                                    }

                                    HStack {
                                        Button("Accetta") {
                                            Task {
                                                await viewModel.acceptParticipant(userId: participant.userId)
                                            }
                                        }
                                        .foregroundColor(AppColors.success)

                                        Button("Rifiuta") {
                                            Task {
                                                await viewModel.rejectParticipant(userId: participant.userId)
                                            }
                                        }
                                        .foregroundColor(AppColors.error)
                                    }
                                }
                                .padding(AppSpacing.sm)
                                .background(AppColors.backgroundSecondary)
                                .cornerRadius(AppSpacing.radiusSmall)
                            }
                        }
                    }
                    .padding(AppSpacing.padding)
                }
            }
        }
        .navigationTitle("Dettaglio Viaggio")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            if viewModel.canJoin {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Partecipa") {
                        showJoinSheet = true
                    }
                }
            }
        }
        .task {
            await viewModel.fetchTravel()
        }
        .sheet(isPresented: $showJoinSheet) {
            NavigationView {
                VStack(spacing: AppSpacing.lg) {
                    Text("Richiedi di Partecipare")
                        .font(AppTypography.h2)

                    Text("Scrivi un messaggio di presentazione (opzionale)")
                        .font(AppTypography.caption)
                        .foregroundColor(AppColors.textSecondary)

                    TextEditor(text: $joinMessage)
                        .frame(height: 120)
                        .padding(8)
                        .background(AppColors.backgroundSecondary)
                        .cornerRadius(AppSpacing.radiusSmall)

                    CustomButton(title: "Invia Richiesta", style: .primary) {
                        Task {
                            await viewModel.joinTravel(message: joinMessage)
                            showJoinSheet = false
                        }
                    }

                    Spacer()
                }
                .padding(AppSpacing.padding)
                .navigationBarTitleDisplayMode(.inline)
                .toolbar {
                    ToolbarItem(placement: .navigationBarLeading) {
                        Button("Annulla") {
                            showJoinSheet = false
                        }
                    }
                }
            }
        }
        .overlay {
            if viewModel.isLoading {
                LoadingView()
            }
        }
    }
}

// MARK: - Preview
struct TravelDetailView_Previews: PreviewProvider {
    static var previews: some View {
        NavigationView {
            TravelDetailView(travelId: 1)
        }
    }
}
