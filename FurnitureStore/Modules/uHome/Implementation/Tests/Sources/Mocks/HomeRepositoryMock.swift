import Foundation
@testable import Home
@testable import NetworkingInterface

final class HomeRepositoryMock: HomeRepositoryProtocol {
    var searchResult: FurnitureSearch?
    var searchError: Error?

    private(set) var lastSearchTerm: String?
    private(set) var lastBrand: String?
    private(set) var lastCategory: String?
    private(set) var lastPage: Int?
    private(set) var searchCallCount = 0

    func searchFurniture(
        for searchTerm: String,
        brand: String?,
        category: String?,
        page: Int
    ) async throws -> FurnitureSearch {
        lastSearchTerm = searchTerm
        lastBrand = brand
        lastCategory = category
        lastPage = page
        searchCallCount += 1

        if let error = searchError {
            throw error
        }

        return searchResult ?? FurnitureSearch(
            furnitureItems: [],
            searchTerm: searchTerm,
            pagination: PaginationInfo(
                hasPreviousPage: false,
                totalItems: 0,
                totalPages: 1,
                hasNextPage: false,
                page: 1,
                itemsPerPage: 0
            )
        )
    }
}
