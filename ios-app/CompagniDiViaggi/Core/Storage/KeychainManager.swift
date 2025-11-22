//
//  KeychainManager.swift
//  Compagni di Viaggi
//
//  Secure Storage for Tokens
//

import Foundation
import Security

class KeychainManager {
    static let shared = KeychainManager()

    private let accessTokenKey = "com.compagnidiviaggi.accessToken"
    private let refreshTokenKey = "com.compagnidiviaggi.refreshToken"

    private init() {}

    // MARK: - Save
    func saveAccessToken(_ token: String) {
        save(key: accessTokenKey, value: token)
    }

    func saveRefreshToken(_ token: String) {
        save(key: refreshTokenKey, value: token)
    }

    // MARK: - Get
    func getAccessToken() -> String? {
        return get(key: accessTokenKey)
    }

    func getRefreshToken() -> String? {
        return get(key: refreshTokenKey)
    }

    // MARK: - Delete
    func deleteAccessToken() {
        delete(key: accessTokenKey)
    }

    func deleteRefreshToken() {
        delete(key: refreshTokenKey)
    }

    func deleteAll() {
        deleteAccessToken()
        deleteRefreshToken()
    }

    // MARK: - Private Methods
    private func save(key: String, value: String) {
        guard let data = value.data(using: .utf8) else { return }

        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrAccount as String: key,
            kSecValueData as String: data,
            kSecAttrAccessible as String: kSecAttrAccessibleWhenUnlockedThisDeviceOnly
        ]

        // Delete existing item first
        SecItemDelete(query as CFDictionary)

        // Add new item
        SecItemAdd(query as CFDictionary, nil)
    }

    private func get(key: String) -> String? {
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrAccount as String: key,
            kSecReturnData as String: true,
            kSecMatchLimit as String: kSecMatchLimitOne
        ]

        var result: AnyObject?
        let status = SecItemCopyMatching(query as CFDictionary, &result)

        guard status == errSecSuccess,
              let data = result as? Data,
              let value = String(data: data, encoding: .utf8) else {
            return nil
        }

        return value
    }

    private func delete(key: String) {
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrAccount as String: key
        ]

        SecItemDelete(query as CFDictionary)
    }
}
