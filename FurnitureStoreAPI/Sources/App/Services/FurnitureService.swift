import Vapor

struct FurnitureService {
	private let repository = FurnitureRepository()
    private let logger = Logger(label: "FurnitureService")

	func search(
		searchTerm: String,
		brand: String?,
		category: String?,
		page: Int
	) -> (items: [FurnitureItem], pagination: PaginationMetadata) {

        if let brand = brand { logger.info("Filtering by brand: \(brand)") }
        if let category = category { logger.info("Filtering by category: \(category)") }
        logger.info("Pagination: page \(page)")

		let (items, totalCount) = repository.search(
			searchTerm: searchTerm,
			brand: brand,
			category: category,
			page: page
		)

		let itemsPerPage = ITEMS_PER_PAGE
		let totalPages = (totalCount + itemsPerPage - 1) / itemsPerPage
		let hasNextPage = page < totalPages
		let hasPreviousPage = page > 1

		let pagination = PaginationMetadata(
			page: page,
			itemsPerPage: itemsPerPage,
			totalItems: totalCount,
			totalPages: totalPages,
			hasNextPage: hasNextPage,
			hasPreviousPage: hasPreviousPage
		)

		return (items, pagination)
	}
}
