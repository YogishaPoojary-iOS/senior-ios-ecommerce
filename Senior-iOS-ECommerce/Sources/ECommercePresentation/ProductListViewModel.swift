import Combine
import ECommerceDomain
import Foundation

@MainActor
public final class ProductListViewModel: ObservableObject {
    @Published public private(set) var products: [Product] = []
    @Published public private(set) var filteredProducts: [Product] = []
    @Published public private(set) var isLoading = false
    @Published public private(set) var errorMessage: String?
    @Published public var searchText = ""

    private let fetchProducts: FetchProductsUseCase
    private var currentPage = 0
    private let pageSize = 20
    private var canLoadMore = true
    private var searchCancellable: AnyCancellable?

    public init(repository: any ProductRepository) {
        self.fetchProducts = FetchProductsUseCase(repository: repository)

        // Combine handles reactive search. The product collection is filtered
        // locally here; server-side search can be added as a separate use case.
        searchCancellable = $searchText
            .map { $0.trimmingCharacters(in: .whitespacesAndNewlines) }
            .debounce(for: .milliseconds(300), scheduler: RunLoop.main)
            .removeDuplicates()
            .sink { [weak self] query in
                guard let self else { return }
                if query.isEmpty {
                    self.filteredProducts = self.products
                } else {
                    self.filteredProducts = self.products.filter {
                        $0.title.localizedCaseInsensitiveContains(query)
                    }
                }
            }
    }

    public func loadInitialPage() async {
        guard products.isEmpty else { return }
        currentPage = 0
        canLoadMore = true
        products = []
        filteredProducts = []
        await loadNextPage()
    }

    public func loadNextPage() async {
        guard !isLoading, canLoadMore else { return }

        isLoading = true
        errorMessage = nil
        defer { isLoading = false }

        do {
            let page = try await fetchProducts.execute(page: currentPage, pageSize: pageSize)
            if page.isEmpty {
                canLoadMore = false
            } else {
                let existingIDs = Set(products.map(\.id))
                let uniqueProducts = page.filter { !existingIDs.contains($0.id) }
                products.append(contentsOf: uniqueProducts)
                currentPage += 1
                if page.count < pageSize {
                    canLoadMore = false
                }
                applySearch()
            }
        } catch {
            errorMessage = "Unable to load products. Please try again."
        }
    }

    public func retry() async {
        await loadNextPage()
    }

    private func applySearch() {
        let query = searchText.trimmingCharacters(in: .whitespacesAndNewlines)
        filteredProducts = query.isEmpty
            ? products
            : products.filter { $0.title.localizedCaseInsensitiveContains(query) }
    }
}
