import Foundation
import NetworkingInterface

public struct GetFurnitureSearchRequest: RequestProtocol {

    public typealias ResponseType = FurnitureSearch

    private let searchTerm: String
    private let brand: String?
    private let category: String?
    private let page: Int

    public init(
        searchTerm: String,
        brand: String? = nil,
        category: String? = nil,
        page: Int = 1
    ) {
        self.searchTerm = searchTerm
        self.brand = brand
        self.category = category
        self.page = page
    }

    // MARK: - RequestProtocol Conformance

    public var path: String {
        let sanitizedTerm = searchTerm.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? ""
        return "/api/search/\(sanitizedTerm)"
    }

    public var method: HTTPMethod {
        return .get
    }

    public var queryItems: [URLQueryItem]? {
        var items = [URLQueryItem]()

        if let brand = brand {
            items.append(URLQueryItem(name: "brand", value: brand))
        }

        if let category = category {
            items.append(URLQueryItem(name: "category", value: category))
        }

        items.append(URLQueryItem(name: "page", value: String(page)))

        return items.isEmpty ? nil : items
    }
}
