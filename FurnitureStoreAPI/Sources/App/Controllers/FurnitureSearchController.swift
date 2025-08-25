import Vapor

struct FurnitureSearchController:  RouteCollection {
    private let service = FurnitureService()
    private let logger = Logger(label: "FurnitureSearchController")

    func boot(routes: any Vapor.RoutesBuilder) throws {
        let searchRoutes = routes.grouped("api", "search")

        searchRoutes.get(":searchTerm", use: show)
    }

    @Sendable func show(req: Request) async throws -> SearchResponse {
        if let searchTerm = req.parameters.get("searchTerm") {
            let brand = req.query[String.self, at: "brand"]
            let category = req.query[String.self, at: "category"]
            var page = req.query[Int.self, at: "page"] ?? 1

            if page < 1 {
                page = 1
                logger.warning("Invalid page number requested (\(req.query[Int.self, at: "page"] ?? 0)), using page 1 instead")
            }

            let (items, pagination) = service.search(
                searchTerm: searchTerm,
                brand: brand,
                category: category,
                page: page
            )

            return SearchResponse(
                searchTerm: searchTerm,
                furnitureItems: items,
                pagination: pagination
            )
        }

        return SearchResponse.empty()
    }
}
