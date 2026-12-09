import SwiftUI
import ECommerceDomain
import ECommerceData

public struct ProductListView: View {
    @StateObject private var viewModel: ProductListViewModel

    public init(repository: any ProductRepository) {
        _viewModel = StateObject(
            wrappedValue: ProductListViewModel(repository: repository)
        )
    }

    public var body: some View {
        NavigationStack {
            Group {
                if viewModel.filteredProducts.isEmpty && viewModel.isLoading {
                    ProgressView("Loading products…")
                } else if let error = viewModel.errorMessage,
                          viewModel.filteredProducts.isEmpty {
                    ContentUnavailableView {
                        Label("Unable to load", systemImage: "wifi.exclamationmark")
                    } description: {
                        Text(error)
                    } actions: {
                        Button("Retry") {
                            Task { await viewModel.retry() }
                        }
                    }
                } else {
                    List(viewModel.filteredProducts) { product in
                        ProductRow(product: product)
                            .onAppear {
                                if product.id == viewModel.filteredProducts.last?.id {
                                    Task { await viewModel.loadNextPage() }
                                }
                            }
                    }
                    .listStyle(.plain)
                }
            }
            .navigationTitle("Discover")
            .searchable(text: $viewModel.searchText, prompt: "Search products")
            .task {
                await viewModel.loadInitialPage()
            }
        }
    }
}

private struct ProductRow: View {
    let product: Product

    var body: some View {
        HStack(spacing: 12) {
            AsyncImage(url: product.thumbnail) { image in
                image.resizable().scaledToFill()
            } placeholder: {
                RoundedRectangle(cornerRadius: 8)
                    .fill(.quaternary)
                    .overlay { Image(systemName: "photo") }
            }
            .frame(width: 76, height: 76)
            .clipShape(RoundedRectangle(cornerRadius: 8))

            VStack(alignment: .leading, spacing: 5) {
                Text(product.title)
                    .font(.headline)
                    .lineLimit(2)
                Text(product.category)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                Text(product.price, format: .currency(code: "USD"))
                    .font(.subheadline.weight(.semibold))
            }
        }
        .padding(.vertical, 4)
    }
}
