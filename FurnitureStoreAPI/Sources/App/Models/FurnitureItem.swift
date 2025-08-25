import Vapor

struct FurnitureItem: Codable, Content, @unchecked Sendable {
    let id, name, category, brand: String
    let description: String
    let price: Double
}

