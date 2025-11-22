//
//  Date+Extensions.swift
//  Compagni di Viaggi
//
//  Date Extensions
//

import Foundation

extension Date {
    // Format as "dd MMM yyyy"
    func formatted() -> String {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .none
        formatter.locale = Locale(identifier: "it_IT")
        return formatter.string(from: self)
    }

    // Check if date is in the past
    var isPast: Bool {
        return self < Date()
    }

    // Check if date is in the future
    var isFuture: Bool {
        return self > Date()
    }

    // Days from now
    var daysFromNow: Int {
        return Calendar.current.dateComponents([.day], from: Date(), to: self).day ?? 0
    }
}

extension ISO8601DateFormatter {
    convenience init(_ formatOptions: Options) {
        self.init()
        self.formatOptions = formatOptions
    }
}

extension Formatter {
    static let iso8601withFractionalSeconds = ISO8601DateFormatter([.withInternetDateTime, .withFractionalSeconds])
    static let iso8601 = ISO8601DateFormatter([.withInternetDateTime])
}

extension JSONDecoder.DateDecodingStrategy {
    static let customISO8601 = custom {
        let container = try $0.singleValueContainer()
        let string = try container.decode(String.self)
        if let date = Formatter.iso8601withFractionalSeconds.date(from: string) ?? Formatter.iso8601.date(from: string) {
            return date
        }
        throw DecodingError.dataCorruptedError(in: container, debugDescription: "Invalid date: \(string)")
    }
}

extension JSONEncoder.DateEncodingStrategy {
    static let customISO8601 = custom {
        var container = $1.singleValueContainer()
        try container.encode(Formatter.iso8601.string(from: $0))
    }
}
