import Testing
import Foundation
@testable import Home
@testable import NetworkingInterface
@testable import CommonMocks

@MainActor
@Test
func testInitialState() async {
    let repository = HomeRepositoryMock()
    let viewModel = HomeViewModel(repository: repository, logger: LoggerMock())

    #expect(viewModel.searchResults.isEmpty)
    #expect(viewModel.searchTerm.isEmpty)
    #expect(!viewModel.isLoading)
    #expect(viewModel.errorMessage == nil)
    #expect(viewModel.selectedBrand == nil)
    #expect(viewModel.selectedCategory == nil)
}

@MainActor
@Test
func testSuccessfulSearch() async throws {
    // Given
    let repository = HomeRepositoryMock()
    let viewModel = HomeViewModel(repository: repository, logger: LoggerMock())

    let expectedItems = [
        FurnitureItem(
            id: "1",
            name: "Chair",
            category: "Chairs",
            brand: "Brand1",
            description: "A nice chair",
            price: 99.99
        )
    ]

    repository.searchResult = FurnitureSearch(
        furnitureItems: expectedItems,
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

    // When
    viewModel.searchTerm = "chair"
    await viewModel.executeSearch()

    try await Task.sleep(nanoseconds: 100_000_000) // Wait for async updates

    // Then
    #expect(viewModel.searchResults.count == 1)
    #expect(repository.lastSearchTerm == "chair")
    #expect(!viewModel.isLoading)
    #expect(viewModel.errorMessage == nil)
}

@MainActor
@Test
func testSearchWithError() async throws {
    // Given
    let repository = HomeRepositoryMock()
    let viewModel = HomeViewModel(repository: repository, logger: LoggerMock())
    repository.searchError = NetworkError.requestFailed(statusCode: 404)

    // When
    viewModel.searchTerm = "chair"
    await viewModel.executeSearch()

    try await Task.sleep(nanoseconds: 100_000_000) // Wait for async updates

    // Then
    #expect(viewModel.searchResults.isEmpty)
    #expect(!viewModel.isLoading)
    #expect(viewModel.errorMessage != nil)
}

@MainActor
@Test
func testEmptySearchClearsResults() async throws {
    // Given
    let repository = HomeRepositoryMock()
    let viewModel = HomeViewModel(repository: repository, logger: LoggerMock())

    // When
    viewModel.searchResults = [
        FurnitureItem(
            id: "1",
            name: "Test",
            category: "Test",
            brand: "Brand",
            description: "A test item",
            price: 10.0
        )
    ]
    viewModel.searchTerm = ""
    await viewModel.executeSearch()

    try await Task.sleep(nanoseconds: 100_000_000) // Wait for async updates

    // Then
    #expect(viewModel.searchResults.isEmpty)
    #expect(repository.searchCallCount == 0)
}
