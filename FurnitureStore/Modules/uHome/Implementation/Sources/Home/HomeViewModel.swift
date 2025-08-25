import Foundation
import NetworkingInterface
import UtilsInterface

@MainActor
final class HomeViewModel: ObservableObject {

    @Published var searchResults: [FurnitureItem] = []
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?
    @Published var searchTerm: String = ""
    @Published var selectedBrand: String?
    @Published var selectedCategory: String?

    private var currentPage: Int = 1
    private var hasNextPage: Bool = true
    private var isFetching: Bool = false

    private let repository: HomeRepositoryProtocol
    private let logger: LoggerProtocol

    private var searchTask: Task<Void, Never>?

    init(repository: HomeRepositoryProtocol, logger: LoggerProtocol) {
        self.repository = repository
        self.logger = logger
    }

    func executeSearch() {
        searchTask?.cancel()
        resetPagination()

        guard !searchTerm.isEmpty else {
            logger.info("[HomeViewModel] Search is empty, return early...")
            searchResults = []
            return
        }

        logger.info("[HomeViewModel] Searching for '\(searchTerm)'...")
        fetchNextPage()
    }

    private func resetPagination() {
        currentPage = 1
        hasNextPage = true
        searchResults = []
    }

    func loadMoreIfNeeded(currentItem item: FurnitureItem) {
        guard let lastItem = searchResults.last,
              lastItem.id == item.id,
              hasNextPage,
              !isFetching else {
            return
        }

        fetchNextPage()
    }

    private func fetchNextPage() {
        guard !isFetching, hasNextPage else { return }

        setLoadingState()

        searchTask = Task {
            do {
                let result = try await repository.searchFurniture(
                    for: searchTerm,
                    brand: selectedBrand,
                    category: selectedCategory,
                    page: currentPage
                )

                if !Task.isCancelled {
                    logger.fine("[HomeViewModel] Received \(result.furnitureItems.count) items for page \(currentPage)")

                    self.searchResults.append(contentsOf: result.furnitureItems)

                    self.hasNextPage = result.pagination.hasNextPage
                    if self.hasNextPage {
                        self.currentPage += 1
                    }
                } else {
                    logger.warning("[HomeViewModel] Search cancelled...")
                }
            } catch let error as NetworkError {
                logger.severe(error.localizedDescription)
                self.errorMessage = error.localizedDescription
            } catch {
                logger.severe("[HomeViewModel] Unknown error occurred: \(error)")
                self.errorMessage = "An error occurred while searching."
            }

            self.isLoading = false
            self.isFetching = false
        }
    }

    var hasActiveFilters: Bool {
        return selectedBrand != nil || selectedCategory != nil
    }

    private func setLoadingState() {
        isLoading = true
        isFetching = true
        errorMessage = nil
    }
}
