//
//  UserDefaultsManager.swift
//  Compagni di Viaggi
//
//  User Defaults for App Settings
//

import Foundation

class UserDefaultsManager {
    static let shared = UserDefaultsManager()

    private let defaults = UserDefaults.standard
    private let currentUserKey = "currentUser"
    private let onboardingCompletedKey = "onboardingCompleted"

    private init() {}

    // MARK: - Current User
    func saveCurrentUser(_ user: User) {
        if let encoded = try? JSONEncoder().encode(user) {
            defaults.set(encoded, forKey: currentUserKey)
        }
    }

    func getCurrentUser() -> User? {
        guard let data = defaults.data(forKey: currentUserKey) else {
            return nil
        }
        return try? JSONDecoder().decode(User.self, from: data)
    }

    func deleteCurrentUser() {
        defaults.removeObject(forKey: currentUserKey)
    }

    // MARK: - Onboarding
    func setOnboardingCompleted(_ completed: Bool) {
        defaults.set(completed, forKey: onboardingCompletedKey)
    }

    func isOnboardingCompleted() -> Bool {
        return defaults.bool(forKey: onboardingCompletedKey)
    }

    // MARK: - Clear All
    func clearAll() {
        deleteCurrentUser()
        setOnboardingCompleted(false)
    }
}
