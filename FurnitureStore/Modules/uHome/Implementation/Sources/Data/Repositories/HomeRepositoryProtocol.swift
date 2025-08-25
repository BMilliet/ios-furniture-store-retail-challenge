protocol HomeRepositoryProtocol {
    func searchFurniture(
        for searchTerm: String,
        brand: String?,
        category: String?,
        page: Int
    ) async throws -> FurnitureSearch
}
