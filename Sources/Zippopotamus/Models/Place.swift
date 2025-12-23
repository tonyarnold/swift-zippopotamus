import Foundation

/// A geographic place returned by the Zippopotam.us API.
public struct Place: Codable, Hashable, Sendable {
    /// Human-readable name of the place.
    public let name: String
    /// Full state or province name.
    public let state: String
    /// State or province abbreviation.
    public let stateAbbreviation: String
    /// Latitude as provided by the API.
    public let latitude: String
    /// Longitude as provided by the API.
    public let longitude: String
    /// Postal code, present when performing city-to-postal lookups.
    public let postCode: String?

    enum CodingKeys: String, CodingKey {
        case name = "place name"
        case state
        case stateAbbreviation = "state abbreviation"
        case latitude
        case longitude
        case postCode = "post code"
    }
}
