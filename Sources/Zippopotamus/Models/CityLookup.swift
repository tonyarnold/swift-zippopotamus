import Foundation

/// Response payload for a state/city lookup of postal codes.
public struct CityLookup: Codable, Hashable, Sendable {
    /// Full country name.
    public let country: String
    /// Country abbreviation.
    public let countryAbbreviation: String
    /// Full state or province name.
    public let state: String
    /// State or province abbreviation.
    public let stateAbbreviation: String
    /// Places associated with the city.
    public let places: [Place]

    enum CodingKeys: String, CodingKey {
        case country
        case countryAbbreviation = "country abbreviation"
        case state
        case stateAbbreviation = "state abbreviation"
        case places
    }
}
