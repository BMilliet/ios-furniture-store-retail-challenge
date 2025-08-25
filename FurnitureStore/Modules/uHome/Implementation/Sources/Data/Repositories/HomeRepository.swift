import NetworkingInterface

final class HomeRepository: HomeRepositoryProtocol {

    private let networkService: NetworkServiceProtocol

    init(networkService: NetworkServiceProtocol) {
        self.networkService = networkService
    }

    func searchFurniture(
        for searchTerm: String,
        brand: String? = nil,
        category: String? = nil,
        page: Int = 1
    ) async throws -> FurnitureSearch {
        let request = GetFurnitureSearchRequest(
            searchTerm: searchTerm.lowercased(),
            brand: brand,
            category: category,
            page: page
        )
        return try await networkService.request(request)
    }
}
