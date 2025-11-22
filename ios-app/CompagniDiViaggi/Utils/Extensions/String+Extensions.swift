//
//  String+Extensions.swift
//  Compagni di Viaggi
//
//  String Extensions
//

import Foundation

extension String {
    // Email validation
    var isValidEmail: Bool {
        let emailRegex = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,64}"
        let emailPredicate = NSPredicate(format: "SELF MATCHES %@", emailRegex)
        return emailPredicate.evaluate(with: self)
    }

    // Remove whitespace
    var trimmed: String {
        return self.trimmingCharacters(in: .whitespacesAndNewlines)
    }

    // Check if empty or whitespace
    var isBlank: Bool {
        return self.trimmed.isEmpty
    }

    // Truncate to length
    func truncated(to length: Int, trailing: String = "...") -> String {
        return self.count > length ? String(self.prefix(length)) + trailing : self
    }

    // Capitalized first letter
    var capitalizedFirst: String {
        return prefix(1).capitalized + dropFirst()
    }
}
