import SwiftUI

struct HomeView: View {
    @ObservedObject private var viewModel: HomeViewModel
    @State private var showingFilters = false
    @State private var tempBrand: String = ""
    @State private var tempCategory: String = ""

    enum Content {
        // Icons
        static let filterIcon = "line.3.horizontal.decrease.circle"
        static let removeFilterIcon = "xmark.circle.fill"

        // Navigation
        static let navigationTitle = "Search Furniture"
        static let filterButtonLabel = "Filter"

        // Search
        static let searchPrompt = "Input an item..."
        static let emptySearchMessage = "Input to search for furniture..."
        static let noResultsPrefix = "No results found for '"
        static let noResultsSuffix = "'"

        // Filters
        static let brandPrefix = "Brand: "
        static let categoryPrefix = "Category: "

        // Error
        static let errorPrefix = "Error: "
    }

    init(viewModel: HomeViewModel) {
        self.viewModel = viewModel
        _tempBrand = State(initialValue: viewModel.selectedBrand ?? "")
        _tempCategory = State(initialValue: viewModel.selectedCategory ?? "")
    }

    var body: some View {
        NavigationStack {
            VStack {
                if viewModel.isLoading {
                    ProgressView()
                } else if let errorMessage = viewModel.errorMessage {
                    Text(Content.errorPrefix + errorMessage)
                        .foregroundColor(.red)
                } else if viewModel.searchResults.isEmpty && !viewModel.searchTerm.isEmpty {
                    Text(Content.noResultsPrefix + viewModel.searchTerm + Content.noResultsSuffix)
                        .foregroundColor(.secondary)
                } else if viewModel.searchResults.isEmpty {
                    Text(Content.emptySearchMessage)
                        .foregroundColor(.secondary)
                } else {
                    ScrollView {
                        LazyVStack(alignment: .leading, spacing: 16) {
                            ForEach(viewModel.searchResults) { item in
                                VStack(alignment: .leading) {
                                    Text(item.name).font(.headline)
                                    Text(item.brand).font(.subheadline).foregroundColor(.secondary)
                                }
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .padding(.horizontal)
                                .onAppear {
                                    viewModel.loadMoreIfNeeded(currentItem: item)
                                }
                            }

                            if viewModel.isLoading {
                                HStack {
                                    ProgressView()
                                        .padding()
                                }
                                .frame(maxWidth: .infinity)
                            }
                        }
                    }
                }
            }
            .navigationTitle(Content.navigationTitle)
            .searchable(text: $viewModel.searchTerm, prompt: Content.searchPrompt)
            .onChange(of: viewModel.searchTerm) {
                viewModel.executeSearch()
            }
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        tempBrand = viewModel.selectedBrand ?? ""
                        tempCategory = viewModel.selectedCategory ?? ""
                        showingFilters = true
                    } label: {
                        Label(Content.filterButtonLabel, systemImage: Content.filterIcon)
                    }
                }
            }
            .sheet(isPresented: $showingFilters) {
                FilterSheet(
                    selectedBrand: $tempBrand,
                    selectedCategory: $tempCategory
                ) {
                    viewModel.selectedBrand = tempBrand.isEmpty ? nil : tempBrand
                    viewModel.selectedCategory = tempCategory.isEmpty ? nil : tempCategory
                    viewModel.executeSearch()
                }
            }
            .safeAreaInset(edge: .top) {
                if viewModel.hasActiveFilters {
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack {
                            if let brand = viewModel.selectedBrand {
                                FilterBadge(text: Content.brandPrefix + brand) {
                                    viewModel.selectedBrand = nil
                                    viewModel.executeSearch()
                                }
                            }
                            if let category = viewModel.selectedCategory {
                                FilterBadge(text: Content.categoryPrefix + category) {
                                    viewModel.selectedCategory = nil
                                    viewModel.executeSearch()
                                }
                            }
                        }
                        .padding(.horizontal)
                    }
                    .padding(.vertical, 8)
                    .background(.ultraThinMaterial)
                }
            }
        }
    }
}
