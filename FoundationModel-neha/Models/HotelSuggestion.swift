import Foundation

/// A lightweight model representing a hotel result from Google Places.
public struct HotelSuggestion: Equatable, Identifiable {
    public let id: String // Google Place ID
    public let name: String
    public let rating: Double?
    public let userRatingsTotal: Int?
    public let address: String?
    public let latitude: Double?
    public let longitude: Double?
    public let priceLevel: Int?
    public let photoReference: String?
}
