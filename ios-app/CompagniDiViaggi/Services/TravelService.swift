//
//  TravelService.swift
//  Compagni di Viaggi
//
//  Travel Service
//

import Foundation

class TravelService {
    static let shared = TravelService()
    private let apiClient = APIClient.shared

    private init() {}

    // MARK: - Get All Travels
    func getTravels(
        page: Int = 1,
        filters: [String: String] = [:]
    ) async throws -> PaginatedResponse<TravelPost> {
        var params = filters
        params["page"] = "\(page)"

        return try await apiClient.request(
            endpoint: "/travels",
            method: .get,
            parameters: params
        )
    }

    // MARK: - Get Travel by ID
    func getTravel(id: Int) async throws -> TravelPost {
        return try await apiClient.request(
            endpoint: "/travels/\(id)",
            method: .get
        )
    }

    // MARK: - Create Travel
    func createTravel(request: CreateTravelRequest) async throws -> TravelPost {
        return try await apiClient.request(
            endpoint: "/travels",
            method: .post,
            body: request
        )
    }

    // MARK: - Update Travel
    func updateTravel(id: Int, updates: [String: Any]) async throws -> TravelPost {
        return try await apiClient.request(
            endpoint: "/travels/\(id)",
            method: .put,
            parameters: updates
        )
    }

    // MARK: - Delete Travel
    func deleteTravel(id: Int) async throws {
        let _: APIResponse<String> = try await apiClient.request(
            endpoint: "/travels/\(id)",
            method: .delete
        )
    }

    // MARK: - Join Travel
    func joinTravel(id: Int, message: String?) async throws {
        let request = JoinTravelRequest(message: message)
        let _: APIResponse<String> = try await apiClient.request(
            endpoint: "/travels/\(id)/join",
            method: .post,
            body: request
        )
    }

    // MARK: - Leave Travel
    func leaveTravel(id: Int) async throws {
        let _: APIResponse<String> = try await apiClient.request(
            endpoint: "/travels/\(id)/leave",
            method: .delete
        )
    }

    // MARK: - Get Participants
    func getParticipants(travelId: Int) async throws -> [TravelParticipant] {
        return try await apiClient.request(
            endpoint: "/travels/\(travelId)/participants",
            method: .get
        )
    }

    // MARK: - Manage Participant (Accept/Reject)
    func manageParticipant(
        travelId: Int,
        userId: Int,
        action: String
    ) async throws {
        let _: APIResponse<String> = try await apiClient.request(
            endpoint: "/travels/\(travelId)/participants/\(userId)",
            method: .put,
            parameters: ["action": action]
        )
    }

    // MARK: - Get My Travels
    func getMyTravels() async throws -> [TravelPost] {
        return try await apiClient.request(
            endpoint: "/users/me/travels",
            method: .get
        )
    }

    // MARK: - Get Joined Travels
    func getJoinedTravels() async throws -> [TravelPost] {
        return try await apiClient.request(
            endpoint: "/users/me/travels/joined",
            method: .get
        )
    }
}
