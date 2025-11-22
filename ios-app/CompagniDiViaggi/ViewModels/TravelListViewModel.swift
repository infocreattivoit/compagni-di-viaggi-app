//
//  TravelListViewModel.swift
//  Compagni di Viaggi
//
//  Travel List ViewModel
//

import Foundation
import SwiftUI

@MainActor
class TravelListViewModel: ObservableObject {
    @Published var travels: [TravelPost] = []
    @Published var isLoading = false
    @Published var errorMessage: String?
    @Published var currentPage = 1
    @Published var hasMorePages = true

    // Filters
    @Published var searchDestination = ""
    @Published var selectedTravelType: TravelStyle?
    @Published var selectedBudgetLevel: BudgetLevel?
    @Published var startDate: Date?
    @Published var endDate: Date?
    @Published var onlyAvailableSpots = false

    private let travelService = TravelService.shared

    // MARK: - Fetch Travels
    func fetchTravels(refresh: Bool = false) async {
        if refresh {
            currentPage = 1
            travels = []
            hasMorePages = true
        }

        guard !isLoading && hasMorePages else { return }

        isLoading = true
        errorMessage = nil

        var filters: [String: String] = [:]

        if !searchDestination.isEmpty {
            filters["destination"] = searchDestination
        }

        if let travelType = selectedTravelType {
            filters["travel_type"] = travelType.rawValue
        }

        if let budgetLevel = selectedBudgetLevel {
            filters["budget_level"] = budgetLevel.rawValue
        }

        if let start = startDate {
            filters["start_date"] = ISO8601DateFormatter().string(from: start)
        }

        if let end = endDate {
            filters["end_date"] = ISO8601DateFormatter().string(from: end)
        }

        if onlyAvailableSpots {
            filters["available_spots"] = "true"
        }

        do {
            let response = try await travelService.getTravels(
                page: currentPage,
                filters: filters
            )

            travels.append(contentsOf: response.data)
            hasMorePages = currentPage < response.totalPages
            currentPage += 1

        } catch {
            errorMessage = error.localizedDescription
        }

        isLoading = false
    }

    // MARK: - Load More
    func loadMore() async {
        await fetchTravels()
    }

    // MARK: - Apply Filters
    func applyFilters() async {
        await fetchTravels(refresh: true)
    }

    // MARK: - Clear Filters
    func clearFilters() async {
        searchDestination = ""
        selectedTravelType = nil
        selectedBudgetLevel = nil
        startDate = nil
        endDate = nil
        onlyAvailableSpots = false

        await fetchTravels(refresh: true)
    }
}
