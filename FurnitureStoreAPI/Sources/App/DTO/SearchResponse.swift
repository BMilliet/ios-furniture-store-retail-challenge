import Vapor

struct SearchResponse: Codable, Content, @unchecked Sendable {
    let searchTerm: String
    let furnitureItems: [FurnitureItem]
    let pagination: PaginationMetadata

    static func empty() -> SearchResponse {
        SearchResponse(
            searchTerm: "",
            furnitureItems: [],
            pagination: PaginationMetadata.empty()
        )
    }
}
