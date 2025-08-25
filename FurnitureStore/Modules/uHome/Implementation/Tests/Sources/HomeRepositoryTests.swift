import Testing
import Foundation
@testable import Home
@testable import NetworkingInterface
@testable import CommonMocks

@MainActor
@Test
func testSearchFurniture() async throws {
    // Given
    let networkService = NetworkServiceMock()
    let repository = HomeRepository(networkService: networkService)

    let expectedResult = FurnitureSearch(
        furnitureItems: [
            FurnitureItem(
                id: "1",
                name: "Chair",
                category: "Chairs",
                brand: "Brand1",
                description: "A nice chair",
                price: 99.99
            )
        ],
        searchTerm: "chair",
        pagination: PaginationInfo(
            hasPreviousPage: false,
            totalItems: 1,
            totalPages: 1,
            hasNextPage: false,
            page: 1,
            itemsPerPage: 10
        )
    )

    networkService.mockResult = expectedResult

    // When
    let result = try await repository.searchFurniture(for: "chair", brand: "Brand1", category: "Chairs", page: 1)

    // Then
    #expect(result == expectedResult)
    #expect(networkService.requestCallCount == 1)

    if let request = networkService.lastRequest as? GetFurnitureSearchRequest {
        #expect(request.path.contains("chair"))
    } else {
        #expect(Bool(false), "Request should be GetFurnitureSearchRequest")
    }
}

@MainActor
@Test
func testSearchFurnitureError() async {
    // Given
    let networkService = NetworkServiceMock()
    let repository = HomeRepository(networkService: networkService)
    let expectedError = NetworkError.requestFailed(statusCode: 404)

    networkService.mockError = expectedError

    // When/Then
    do {
        _ = try await repository.searchFurniture(for: "chair", brand: nil, category: nil, page: 1)
        #expect(Bool(false), "Should throw an error")
    } catch let error as NetworkError {
        if case .requestFailed(let statusCode) = error {
            #expect(statusCode == 404)
        } else {
            #expect(Bool(false), "Wrong error type")
        }
    } catch {
        #expect(Bool(false), "Wrong error type")
    }
}
