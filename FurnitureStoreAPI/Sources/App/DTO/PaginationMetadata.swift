import Vapor

struct PaginationMetadata: Codable, Content, @unchecked Sendable {
    let page: Int
    let itemsPerPage: Int
    let totalItems: Int
    let totalPages: Int
    let hasNextPage: Bool
    let hasPreviousPage: Bool

    static func empty() -> PaginationMetadata {
        PaginationMetadata(
            page: 1,
            itemsPerPage: 0,
            totalItems: 0,
            totalPages: 0,
            hasNextPage: false,
            hasPreviousPage: false
        )
    }
}
