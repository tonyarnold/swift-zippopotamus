import Foundation

/// Errors thrown by the Zippopotamus client.
public enum ZippopotamusError: LocalizedError, Sendable {
    /// The request URL could not be built.
    case invalidURL
    /// The server returned a non-success status code.
    case httpStatus(code: Int)
    /// Decoding failed for the response payload.
    case decodingFailed(underlying: Error)

    public var errorDescription: String? {
        switch self {
        case .invalidURL:
            "Unable to build request URL."
        case .httpStatus(let code):
            "Received HTTP status \(code) from Zippopotam.us."
        case .decodingFailed(let underlying):
            "Failed to decode Zippopotam.us response: \(underlying.localizedDescription)"
        }
    }
}
