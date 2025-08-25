import Foundation

public struct PaginationInfo: Decodable, Equatable {
    public let hasPreviousPage: Bool
    public let totalItems: Int
    public let totalPages: Int
    public let hasNextPage: Bool
    public let page: Int
    public let itemsPerPage: Int
}

public struct FurnitureSearch: Decodable, Equatable {
    public let furnitureItems: [FurnitureItem]
    public let searchTerm: String
    public let pagination: PaginationInfo
}
