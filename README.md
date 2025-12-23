# Zippopotamus

Swift client for the [Zippopotam.us](https://zippopotam.us) postal code API.

## Features
- Async/await API using `URLSession`.
- Codable models for postal-code, city, and nearby lookups.
- Dependency-injectable HTTP client for testing.

## Requirements
- Swift 6.2+
- iOS 18 / macCatalyst 18 / macOS 15 / tvOS 18 / watchOS 11 / visionOS 2

## Installation
Add to your `Package.swift` dependencies:

```swift
.package(url: "https://github.com/your-org/swift-zippopotamus.git", from: "0.1.0")
```

Then include the product:

```swift
.product(name: "Zippopotamus", package: "swift-zippopotamus")
```

## Usage

```swift
import Zippopotamus

let client = ZippopotamusClient()

// Postal code lookup
let lookup = try await client.lookupPostalCode(country: "US", postalCode: "90210")
print(lookup.places.first?.name ?? "Unknown") // Beverly Hills

// City -> postal codes
let city = try await client.lookupPostalCodes(country: "US", state: "MA", city: "Belmont")
print(city.places.map(\.postCode))

// Nearby postal codes
let nearby = try await client.lookupNearbyPostalCodes(country: "US", postalCode: "90210")
print(nearby.nearby.first?.postCode)
```

## Notes
- The API is public and does not require an API key. Be considerate with request volume.
- Data is sourced by Zippopotam.us from GeoNames and may change; please remember to handle errors and HTTP statuses gracefully in your app.
