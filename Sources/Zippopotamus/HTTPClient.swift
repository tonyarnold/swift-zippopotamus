import Foundation

/// Protocol to allow injecting mock network clients for testing.
public protocol HTTPClient: Sendable {
    /// Fetches data for the given request, matching `URLSession.data(for:delegate:)`.
    func data(for request: URLRequest, delegate: (any URLSessionTaskDelegate)?) async throws -> (
        Data, URLResponse
    )
}

extension URLSession: HTTPClient {}
