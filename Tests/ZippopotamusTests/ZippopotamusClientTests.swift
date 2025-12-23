import Foundation
import Testing

@testable import Zippopotamus

struct ZippopotamusClientTests {
    @Test func postalCodeLookupDecodesResponse() async throws {
        let json = #"""
            {
              "post code": "90210",
              "country": "United States",
              "country abbreviation": "US",
              "places": [
                {
                  "place name": "Beverly Hills",
                  "longitude": "-118.4065",
                  "state": "California",
                  "state abbreviation": "CA",
                  "latitude": "34.0901"
                }
              ]
            }
            """#.data(using: .utf8)!

        let mock = MockHTTPClient { request in
            let response = HTTPURLResponse(
                url: request.url!,
                statusCode: 200,
                httpVersion: nil,
                headerFields: [:]
            )!
            return (json, response)
        }

        let client = ZippopotamusClient(session: mock)
        let result = try await client.lookupPostalCode(country: "US", postalCode: "90210")

        #expect(result.postCode == "90210")
        #expect(result.countryAbbreviation == "US")
        #expect(result.places.first?.name == "Beverly Hills")
    }

    @Test func cityLookupDecodesResponse() async throws {
        let json = #"""
            {
              "country": "United States",
              "country abbreviation": "US",
              "state": "Massachusetts",
              "state abbreviation": "MA",
              "places": [
                {
                  "place name": "Belmont",
                  "longitude": "-71.4704",
                  "state": "Massachusetts",
                  "state abbreviation": "MA",
                  "latitude": "42.4128",
                  "post code": "02478"
                }
              ]
            }
            """#.data(using: .utf8)!

        let mock = MockHTTPClient { request in
            let response = HTTPURLResponse(
                url: request.url!,
                statusCode: 200,
                httpVersion: nil,
                headerFields: [:]
            )!
            return (json, response)
        }

        let client = ZippopotamusClient(session: mock)
        let result = try await client.lookupPostalCodes(country: "US", state: "MA", city: "Belmont")

        #expect(result.stateAbbreviation == "MA")
        #expect(result.places.first?.postCode == "02478")
    }

    @Test func lookupBuildsLowercasedCountryPath() async throws {
        let capture = PathCapture()
        let json = #"""
        {
          "post code": "01001",
          "country": "United States",
          "country abbreviation": "US",
          "places": [
            {
              "place name": "Agawam",
              "longitude": "-72.6227",
              "state": "Massachusetts",
              "state abbreviation": "MA",
              "latitude": "42.0626"
            }
          ]
        }
        """#.data(using: .utf8)!

        let mock = MockHTTPClient { request in
            await capture.store(request.url?.path ?? "")
            let response = HTTPURLResponse(
                url: request.url!,
                statusCode: 200,
                httpVersion: nil,
                headerFields: [:]
            )!
            return (json, response)
        }

        let client = ZippopotamusClient(session: mock)
        _ = try await client.lookupPostalCode(country: "US", postalCode: "01001")

        let capturedPath = await capture.value
        #expect(capturedPath == "/us/01001")
    }

    @Test func nearbyLookupDecodesResponse() async throws {
        let json = #"""
        {
          "near latitude": 34.0901,
          "near longitude": -118.4065,
          "nearby": [
            {
              "place name": "West Hollywood",
              "state": "California",
              "state abbreviation": "CA",
              "post code": "90069",
              "distance": 1.58
            }
          ]
        }
        """#.data(using: .utf8)!

        let mock = MockHTTPClient { request in
            let response = HTTPURLResponse(
                url: request.url!,
                statusCode: 200,
                httpVersion: nil,
                headerFields: [:]
            )!
            return (json, response)
        }

        let client = ZippopotamusClient(session: mock)
        let result = try await client.lookupNearbyPostalCodes(country: "US", postalCode: "90210")

        #expect(result.nearby.first?.postCode == "90069")
        #expect(result.nearLatitude == 34.0901)
    }

    @Test func propagatesHTTPErrorStatus() async {
        let mock = MockHTTPClient { request in
            let response = HTTPURLResponse(
                url: request.url!,
                statusCode: 404,
                httpVersion: nil,
                headerFields: [:]
            )!
            return (Data(), response)
        }

        let client = ZippopotamusClient(session: mock)

        var received404 = false
        do {
            _ = try await client.lookupPostalCode(country: "US", postalCode: "00000")
        } catch ZippopotamusError.httpStatus(let code) {
            received404 = code == 404
        } catch {
            received404 = false
        }

        #expect(received404)
    }
}

private struct MockHTTPClient: HTTPClient {
    let handler: @Sendable (URLRequest) async throws -> (Data, URLResponse)

    func data(for request: URLRequest, delegate: (any URLSessionTaskDelegate)?) async throws -> (
        Data, URLResponse
    ) {
        try await handler(request)
    }
}

private actor PathCapture {
    private(set) var value: String = ""

    func store(_ newValue: String) {
        value = newValue
    }
}
