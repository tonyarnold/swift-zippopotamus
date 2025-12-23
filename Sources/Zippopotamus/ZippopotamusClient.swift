import Foundation

/// Async client for the public Zippopotam.us API.
public struct ZippopotamusClient: Sendable {
    private let session: HTTPClient
    private let baseURL: URL

    /// Creates a client with optional custom session and base URL.
    public init(
        session: HTTPClient = URLSession.shared,
        baseURL: URL = URL(string: "https://api.zippopotam.us")!
    ) {
        self.session = session
        self.baseURL = baseURL
    }

    /// Looks up details for a specific country and postal code.
    /// - Parameters:
    ///   - country: ISO 3166-1 alpha-2 country code.
    ///   - postalCode: The postal code to look up.
    /// - Returns: Structured location details.
    public func lookupPostalCode(
        country: CountryCode,
        postalCode: String
    ) async throws -> PostalCodeLookup {
        let url =
            baseURL
            .appending(path: country.rawValue)
            .appending(path: postalCode)

        return try await fetch(url: url, as: PostalCodeLookup.self)
    }

    /// Lists nearby postal codes for a given postal code.
    /// - Parameters:
    ///   - country: ISO 3166-1 alpha-2 country code.
    ///   - postalCode: The postal code to search around.
    /// - Returns: Nearby postal codes with their places and distance.
    public func lookupNearbyPostalCodes(
        country: CountryCode,
        postalCode: String
    ) async throws -> NearbyLookup {
        let url =
            baseURL
            .appending(path: "nearby")
            .appending(path: country.rawValue)
            .appending(path: postalCode)

        return try await fetch(url: url, as: NearbyLookup.self)
    }

    /// Lists postal codes for a given state and city.
    /// - Parameters:
    ///   - country: ISO 3166-1 alpha-2 country code.
    ///   - state: State or province name or abbreviation as expected by the API.
    ///   - city: City name.
    public func lookupPostalCodes(
        country: CountryCode,
        state: String,
        city: String
    ) async throws -> CityLookup {
        let url =
            baseURL
            .appending(path: country.rawValue)
            .appending(path: state)
            .appending(path: city)

        return try await fetch(url: url, as: CityLookup.self)
    }

    private func fetch<Response: Decodable>(url: URL, as type: Response.Type) async throws
        -> Response
    {
        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        request.cachePolicy = .reloadIgnoringLocalCacheData

        let (data, response) = try await session.data(for: request, delegate: nil)

        guard let http = response as? HTTPURLResponse else {
            throw ZippopotamusError.httpStatus(code: -1)
        }

        guard (200..<300).contains(http.statusCode) else {
            throw ZippopotamusError.httpStatus(code: http.statusCode)
        }

        do {
            return try JSONDecoder().decode(Response.self, from: data)
        } catch {
            throw ZippopotamusError.decodingFailed(underlying: error)
        }
    }
}
