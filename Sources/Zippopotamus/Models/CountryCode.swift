import Foundation

/// ISO 3166-1 alpha-2 country code wrapper that preserves openness for future countries.
public struct CountryCode: Hashable, Sendable, Codable, ExpressibleByStringLiteral {
    /// Lowercased two-letter country code.
    public let rawValue: String

    /// Creates a country code from any string, lowercasing the value.
    public init(_ value: String) {
        self.rawValue = value.lowercased()
    }

    /// Creates a country code from a string literal, lowercasing the value.
    public init(stringLiteral value: String) {
        self.init(value)
    }
}
