import Foundation

/// A nearby place returned when searching around a postal code.
public struct NearbyPlace: Codable, Hashable, Sendable {
    /// Human-readable name of the place.
    public let name: String
    /// Full state or province name.
    public let state: String
    /// State or province abbreviation.
    public let stateAbbreviation: String
    /// Postal code of the nearby place.
    public let postCode: String
    /// Distance from the queried postal code, in kilometers.
    public let distance: Double

    enum CodingKeys: String, CodingKey {
        case name = "place name"
        case state
        case stateAbbreviation = "state abbreviation"
        case postCode = "post code"
        case distance
    }
}
