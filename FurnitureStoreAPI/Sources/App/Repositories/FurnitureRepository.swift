import Foundation
import Vapor

struct FurnitureRepository {

    let data = DatabaseMock()

    func search(
        searchTerm: String,
        brand: String? = nil,
        category: String? = nil,
        page: Int = 1
    ) -> (items: [FurnitureItem], totalCount: Int) {
        // Ensure page is valid
        let validPage = max(1, page)

        let items = try! JSONDecoder().decode([FurnitureItem].self, from: data.jsonData())

        var filteredItems = [FurnitureItem]()

        // Normalize search parameters
        let normalizedSearchTerm = searchTerm.normalize()
        let normalizedBrand = brand?.normalize()
        let normalizedCategory = category?.normalize()

        for item in items {
            // Normalize item fields for comparison
            let normalizedItemName = item.name.normalize()
            let normalizedItemDescription = item.description.normalize()
            let normalizedItemCategory = item.category.normalize()
            let normalizedItemBrand = item.brand.normalize()

            // Check if item matches search term
            if normalizedItemName.contains(normalizedSearchTerm)
                || normalizedItemDescription.contains(normalizedSearchTerm)
                || normalizedItemCategory.contains(normalizedSearchTerm)
                || normalizedItemBrand.contains(normalizedSearchTerm) {

                // Check brand filter
                if let brand = normalizedBrand, !brand.isEmpty {
                    if !normalizedItemBrand.contains(brand) {
                        continue
                    }
                }

                // Check category filter
                if let category = normalizedCategory, !category.isEmpty {
                    if !normalizedItemCategory.contains(category) {
                        continue
                    }
                }

                filteredItems.append(item)
            }
        }

        // Get the total count before pagination
        let totalCount = filteredItems.count

        // Apply pagination with fixed items per page
        let startIndex = (validPage - 1) * ITEMS_PER_PAGE
        let endIndex = min(startIndex + ITEMS_PER_PAGE, filteredItems.count)

        // Return the paginated items and total count
        if startIndex < filteredItems.count {
            let paginatedItems = Array(filteredItems[startIndex..<endIndex])
            return (paginatedItems, totalCount)
        } else {
            return ([], totalCount)
        }
    }
}
