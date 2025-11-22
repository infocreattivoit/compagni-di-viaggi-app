//
//  TravelDetailViewModel.swift
//  Compagni di Viaggi
//
//  Travel Detail ViewModel
//

import Foundation
import SwiftUI

@MainActor
class TravelDetailViewModel: ObservableObject {
    @Published var travel: TravelPost?
    @Published var participants: [TravelParticipant] = []
    @Published var pendingParticipants: [TravelParticipant] = []
    @Published var isLoading = false
    @Published var errorMessage: String?
    @Published var successMessage: String?
    @Published var userParticipation: TravelParticipant?

    private let travelService = TravelService.shared
    let travelId: Int

    init(travelId: Int) {
        self.travelId = travelId
    }

    // MARK: - Fetch Travel
    func fetchTravel() async {
        isLoading = true
        errorMessage = nil

        do {
            travel = try await travelService.getTravel(id: travelId)
            await fetchParticipants()
        } catch {
            errorMessage = error.localizedDescription
        }

        isLoading = false
    }

    // MARK: - Fetch Participants
    func fetchParticipants() async {
        do {
            let allParticipants = try await travelService.getParticipants(travelId: travelId)

            participants = allParticipants.filter { $0.status == .accepted }
            pendingParticipants = allParticipants.filter { $0.status == .pending }

            // Check current user participation
            if let currentUserId = UserDefaultsManager.shared.getCurrentUser()?.id {
                userParticipation = allParticipants.first { $0.userId == currentUserId }
            }

        } catch {
            errorMessage = error.localizedDescription
        }
    }

    // MARK: - Join Travel
    func joinTravel(message: String?) async {
        isLoading = true
        errorMessage = nil

        do {
            try await travelService.joinTravel(id: travelId, message: message)
            successMessage = "Richiesta inviata con successo!"
            await fetchTravel()
        } catch {
            errorMessage = error.localizedDescription
        }

        isLoading = false
    }

    // MARK: - Leave Travel
    func leaveTravel() async {
        isLoading = true
        errorMessage = nil

        do {
            try await travelService.leaveTravel(id: travelId)
            successMessage = "Hai lasciato il viaggio"
            await fetchTravel()
        } catch {
            errorMessage = error.localizedDescription
        }

        isLoading = false
    }

    // MARK: - Accept Participant
    func acceptParticipant(userId: Int) async {
        do {
            try await travelService.manageParticipant(
                travelId: travelId,
                userId: userId,
                action: "accept"
            )
            successMessage = "Partecipante accettato!"
            await fetchParticipants()
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    // MARK: - Reject Participant
    func rejectParticipant(userId: Int) async {
        do {
            try await travelService.manageParticipant(
                travelId: travelId,
                userId: userId,
                action: "reject"
            )
            successMessage = "Partecipante rifiutato"
            await fetchParticipants()
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    // MARK: - Check if User is Creator
    var isCreator: Bool {
        guard let travel = travel,
              let currentUserId = UserDefaultsManager.shared.getCurrentUser()?.id else {
            return false
        }
        return travel.creatorId == currentUserId
    }

    // MARK: - Can Join
    var canJoin: Bool {
        guard let travel = travel else { return false }
        return userParticipation == nil && !travel.isFull && !isCreator
    }
}
