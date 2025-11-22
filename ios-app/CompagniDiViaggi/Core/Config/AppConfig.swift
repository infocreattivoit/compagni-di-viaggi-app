//
//  AppConfig.swift
//  Compagni di Viaggi
//
//  App Configuration
//

import Foundation

enum AppConfig {
    // MARK: - API Configuration
    static let baseURL = "https://your-api-domain.com/api"
    static let apiVersion = "v1"

    // MARK: - App Settings
    static let itemsPerPage = 12
    static let maxMessageLength = 2000
    static let spamThreshold = 10
    static let passwordMinLength = 8
    static let minAge = 18

    // MARK: - Upload Settings
    static let maxProfilePhotoSize = 5 * 1024 * 1024 // 5MB
    static let maxTravelCoverSize = 10 * 1024 * 1024 // 10MB
    static let maxVerificationDocSize = 10 * 1024 * 1024 // 10MB

    static let allowedImageFormats = ["jpg", "jpeg", "png"]
    static let allowedDocumentFormats = ["jpg", "jpeg", "png", "pdf"]

    // MARK: - Chat Settings
    static let chatPollingInterval: TimeInterval = 3.0
    static let chatMessageBatchSize = 50

    // MARK: - Build Configuration
    static var isDebug: Bool {
        #if DEBUG
        return true
        #else
        return false
        #endif
    }

    // MARK: - API Endpoints
    enum Endpoint {
        static let auth = "/auth"
        static let users = "/users"
        static let travels = "/travels"
        static let chat = "/chat"
        static let reviews = "/reviews"
        static let upload = "/upload"
        static let notifications = "/notifications"
    }
}
