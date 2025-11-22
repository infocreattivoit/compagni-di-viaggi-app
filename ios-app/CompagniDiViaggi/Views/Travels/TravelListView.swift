//
//  TravelListView.swift
//  Compagni di Viaggi
//
//  Travel List Screen
//

import SwiftUI

struct TravelListView: View {
    @StateObject private var viewModel = TravelListViewModel()
    @State private var showFilters = false

    var body: some View {
        NavigationView {
            ScrollView {
                LazyVStack(spacing: AppSpacing.sm) {
                    ForEach(viewModel.travels) { travel in
                        NavigationLink(destination: TravelDetailView(travelId: travel.id)) {
                            TravelCardView(travel: travel)
                        }
                        .buttonStyle(PlainButtonStyle())
                    }

                    if viewModel.hasMorePages {
                        ProgressView()
                            .onAppear {
                                Task {
                                    await viewModel.loadMore()
                                }
                            }
                    }
                }
                .padding(AppSpacing.padding)
            }
            .navigationTitle("Viaggi")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        showFilters = true
                    } label: {
                        Image(systemName: "line.3.horizontal.decrease.circle")
                    }
                }
            }
            .task {
                if viewModel.travels.isEmpty {
                    await viewModel.fetchTravels(refresh: true)
                }
            }
            .refreshable {
                await viewModel.fetchTravels(refresh: true)
            }
            .sheet(isPresented: $showFilters) {
                FilterView(viewModel: viewModel)
            }
            .overlay {
                if viewModel.isLoading && viewModel.travels.isEmpty {
                    LoadingView()
                }
            }
        }
    }
}

// MARK: - Travel Card View
struct TravelCardView: View {
    let travel: TravelPost

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            // Cover Image
            ZStack(alignment: .topLeading) {
                AppColors.gradient
                    .frame(height: 150)

                VStack(alignment: .leading, spacing: 4) {
                    Text(travel.travelType.emoji + " " + travel.travelType.displayName)
                        .font(AppTypography.small)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 4)
                        .background(Color.white.opacity(0.9))
                        .cornerRadius(AppSpacing.radiusSmall)

                    Text(travel.status.displayName)
                        .font(AppTypography.small)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 4)
                        .background(AppColors.success.opacity(0.9))
                        .foregroundColor(.white)
                        .cornerRadius(AppSpacing.radiusSmall)
                }
                .padding(AppSpacing.xs)
            }

            // Content
            VStack(alignment: .leading, spacing: AppSpacing.xs) {
                Text(travel.title)
                    .font(AppTypography.h3)
                    .foregroundColor(AppColors.textPrimary)

                HStack {
                    Label(travel.destination + ", " + travel.country, systemImage: "mappin.circle.fill")
                    Spacer()
                    Label(travel.startDate.formatted(date: .abbreviated, time: .omitted), systemImage: "calendar")
                }
                .font(AppTypography.caption)
                .foregroundColor(AppColors.textSecondary)

                Text(travel.description)
                    .font(AppTypography.caption)
                    .foregroundColor(AppColors.textPrimary)
                    .lineLimit(2)

                HStack {
                    if let creatorName = travel.creatorFirstName {
                        Text(creatorName)
                            .font(AppTypography.small)
                            .foregroundColor(AppColors.textSecondary)
                    }

                    Spacer()

                    Text("\(travel.availableSpots) posti liberi")
                        .font(AppTypography.smallBold)
                        .foregroundColor(AppColors.primary)
                }
                .padding(.top, 4)
            }
            .padding(AppSpacing.sm)
        }
        .background(Color.white)
        .cornerRadius(AppSpacing.radiusMedium)
        .shadow(color: .black.opacity(0.1), radius: 4, x: 0, y: 2)
    }
}

// MARK: - Filter View
struct FilterView: View {
    @Environment(\.dismiss) var dismiss
    @ObservedObject var viewModel: TravelListViewModel

    var body: some View {
        NavigationView {
            Form {
                Section("Ricerca") {
                    TextField("Destinazione", text: $viewModel.searchDestination)
                }

                Section("Tipo di Viaggio") {
                    Picker("Tipo", selection: $viewModel.selectedTravelType) {
                        Text("Tutti").tag(nil as TravelStyle?)
                        ForEach(TravelStyle.allCases, id: \.self) { type in
                            Text(type.emoji + " " + type.displayName).tag(type as TravelStyle?)
                        }
                    }
                }

                Section("Budget") {
                    Picker("Budget", selection: $viewModel.selectedBudgetLevel) {
                        Text("Tutti").tag(nil as BudgetLevel?)
                        ForEach(BudgetLevel.allCases, id: \.self) { level in
                            Text(level.displayName).tag(level as BudgetLevel?)
                        }
                    }
                }

                Section("Disponibilità") {
                    Toggle("Solo posti disponibili", isOn: $viewModel.onlyAvailableSpots)
                }
            }
            .navigationTitle("Filtri")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Reset") {
                        Task {
                            await viewModel.clearFilters()
                        }
                    }
                }

                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Applica") {
                        Task {
                            await viewModel.applyFilters()
                            dismiss()
                        }
                    }
                }
            }
        }
    }
}

// MARK: - Preview
struct TravelListView_Previews: PreviewProvider {
    static var previews: some View {
        TravelListView()
    }
}
