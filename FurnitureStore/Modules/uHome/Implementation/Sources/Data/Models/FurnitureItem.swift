import Foundation

public struct FurnitureItem: Decodable, Equatable, Identifiable {
    public let id: String
    public let name: String
    public let category: String
    public let brand: String
    public let description: String
    public let price: Double
}
