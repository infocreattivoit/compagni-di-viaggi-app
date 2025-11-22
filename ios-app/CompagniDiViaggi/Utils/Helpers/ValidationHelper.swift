//
//  ValidationHelper.swift
//  Compagni di Viaggi
//
//  Validation Helpers
//

import Foundation

enum ValidationHelper {
    // MARK: - Email Validation
    static func isValidEmail(_ email: String) -> Bool {
        return email.isValidEmail
    }

    // MARK: - Password Validation
    static func isValidPassword(_ password: String) -> Bool {
        return password.count >= AppConfig.passwordMinLength
    }

    // MARK: - Age Validation
    static func isValidAge(_ dateOfBirth: Date) -> Bool {
        let calendar = Calendar.current
        let now = Date()
        let ageComponents = calendar.dateComponents([.year], from: dateOfBirth, to: now)
        let age = ageComponents.year ?? 0
        return age >= AppConfig.minAge
    }

    // MARK: - Username Validation
    static func isValidUsername(_ username: String) -> Bool {
        return username.count >= 3 && username.count <= 50
    }

    // MARK: - Travel Validation
    static func isValidTravelTitle(_ title: String) -> Bool {
        return title.trimmed.count >= 5
    }

    static func isValidTravelDescription(_ description: String) -> Bool {
        return description.trimmed.count >= 20
    }

    static func isValidDateRange(start: Date, end: Date) -> Bool {
        return start < end && start >= Date()
    }

    // MARK: - Message Validation
    static func isValidMessage(_ message: String) -> Bool {
        let trimmed = message.trimmed
        return !trimmed.isEmpty && trimmed.count <= AppConfig.maxMessageLength
    }

    // MARK: - Review Validation
    static func isValidReviewScore(_ score: Int) -> Bool {
        return score >= 1 && score <= 5
    }
}
