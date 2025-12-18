import Foundation

/// A minimal service for querying Geoapify Places for hotel suggestions near a destination.
/// This keeps the rest of the itinerary/activities unchanged and only fetches real-time hotel names.
/// API key is read from Info.plist under the key `GEOAPIFY_API_KEY`; if missing, a default key is used.
actor GooglePlacesService {
    static let shared = GooglePlacesService()
    private init() {}

    // MARK: - Geoapify response models

    private struct GeoapifyGeocodeResponse: Decodable {
        let features: [Feature]
        struct Feature: Decodable {
            let properties: Properties
            struct Properties: Decodable {
                let lat: Double
                let lon: Double
            }
        }
    }

    private struct GeoapifyPlacesResponse: Decodable {
        let features: [Feature]
        struct Feature: Decodable {
            let properties: Properties
            let geometry: Geometry?
            struct Properties: Decodable {
                let place_id: String?
                let name: String?
                let address_line1: String?
                let address_line2: String?
                let lat: Double?
                let lon: Double?
            }
            struct Geometry: Decodable {
                let coordinates: [Double]? // [lon, lat]
            }
        }
    }

    /// Fetch top hotel names near a textual location using Geoapify Places.
    /// We only return the hotel name (and a stable id). Other fields remain nil
    /// so that itinerary titles/descriptions/activities remain exactly as-is.
    /// - Parameters:
    ///   - query: A textual place (e.g., "Mt. Fuji" or "Kawaguchiko").
    ///   - limit: Maximum number of results to return.
    func fetchTopHotels(near query: String, limit: Int = 5) async throws -> [HotelSuggestion] {
        let apiKey = try readAPIKey()

        // 1) Geocode the query to get coordinates
        let encodedQuery = query.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? query
        guard let geocodeURL = URL(string: "https://api.geoapify.com/v1/geocode/search?text=\(encodedQuery)&apiKey=\(apiKey)") else {
            throw URLError(.badURL)
        }

        var geocodeRequest = URLRequest(url: geocodeURL)
        geocodeRequest.httpMethod = "GET"
        let (geocodeData, geocodeResponse) = try await URLSession.shared.data(for: geocodeRequest)
        guard let geocodeHTTP = geocodeResponse as? HTTPURLResponse, (200..<300).contains(geocodeHTTP.statusCode) else {
            throw URLError(.badServerResponse)
        }

        let geocode = try JSONDecoder().decode(GeoapifyGeocodeResponse.self, from: geocodeData)
        guard let first = geocode.features.first else {
            // No coordinates found for this query; return empty results
            return []
        }
        let lat = first.properties.lat
        let lon = first.properties.lon

        // 2) Query places for hotels around the coordinates (Geoapify doesn't expose user ratings)
        let radiusMeters = 5000
        guard let placesURL = URL(string: "https://api.geoapify.com/v2/places?categories=accommodation.hotel&filter=circle:\(lon),\(lat),\(radiusMeters)&bias=proximity:\(lon),\(lat)&limit=\(limit)&apiKey=\(apiKey)") else {
            throw URLError(.badURL)
        }

        var placesRequest = URLRequest(url: placesURL)
        placesRequest.httpMethod = "GET"
        let (placesData, placesResponse) = try await URLSession.shared.data(for: placesRequest)
        guard let placesHTTP = placesResponse as? HTTPURLResponse, (200..<300).contains(placesHTTP.statusCode) else {
            throw URLError(.badServerResponse)
        }

        let decoded = try JSONDecoder().decode(GeoapifyPlacesResponse.self, from: placesData)

        // Map to HotelSuggestion returning only the name (and id). Other fields remain nil.
        let suggestions: [HotelSuggestion] = decoded.features.compactMap { feature in
            let p = feature.properties
            guard let name = p.name, !name.isEmpty else { return nil }
            let id = p.place_id ?? (name + ":" + String(p.lat ?? 0) + "," + String(p.lon ?? 0))
            return HotelSuggestion(
                id: id,
                name: name,
                rating: nil,
                userRatingsTotal: nil,
                address: nil,
                latitude: nil,
                longitude: nil,
                priceLevel: nil,
                photoReference: nil
            )
        }

        return suggestions.count > limit ? Array(suggestions.prefix(limit)) : suggestions
    }

    private func readAPIKey() throws -> String {
        // Prefer Info.plist key if present; otherwise fall back to the provided key.
        if let apiKey = Bundle.main.object(forInfoDictionaryKey: "GEOAPIFY_API_KEY") as? String, !apiKey.isEmpty {
            return apiKey
        }
        // Hardcoded per user request
        return "1231038e66634922aa59131c4e55ebf3"
    }
}
