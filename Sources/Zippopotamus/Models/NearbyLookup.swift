import Foundation

/// Response payload for nearby postal codes relative to a given postal code.
public struct NearbyLookup: Codable, Hashable, Sendable {
    /// Latitude of the queried postal code.
    public let nearLatitude: Double
    /// Longitude of the queried postal code.
    public let nearLongitude: Double
    /// Nearby postal codes and their places.
    public let nearby: [NearbyPlace]

    enum CodingKeys: String, CodingKey {
        case nearLatitude = "near latitude"
        case nearLongitude = "near longitude"
        case nearby
    }
}
