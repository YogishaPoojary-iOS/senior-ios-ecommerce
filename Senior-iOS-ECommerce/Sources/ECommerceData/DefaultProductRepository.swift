import ECommerceDomain

public actor DefaultProductRepository: ProductRepository {
    private let client: ProductAPIClient
    private let cache: any ProductCache

    public init(client: ProductAPIClient, cache: any ProductCache) {
        self.client = client
        self.cache = cache
    }

    public func fetchProducts(page: Int, pageSize: Int) async throws -> [Product] {
        let cacheKey = "products-page-\(page)-size-\(pageSize)"

        // Return cached page if available.
        if let cached = await cache.products(for: cacheKey) {
            return cached
        }

        let response = try await client.fetchProducts(page: page, pageSize: pageSize)
        await cache.save(response.products, for: cacheKey)
        return response.products
    }
}
