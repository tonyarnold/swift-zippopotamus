import Foundation

/// Response payload for a country/postal code lookup.
public struct PostalCodeLookup: Codable, Hashable, Sendable {
    /// Postal code that was looked up.
    public let postCode: String
    /// Full country name.
    public let country: String
    /// Country abbreviation.
    public let countryAbbreviation: String
    /// Places associated with this postal code.
    public let places: [Place]

    enum CodingKeys: String, CodingKey {
        case postCode = "post code"
        case country
        case countryAbbreviation = "country abbreviation"
        case places
    }
}
