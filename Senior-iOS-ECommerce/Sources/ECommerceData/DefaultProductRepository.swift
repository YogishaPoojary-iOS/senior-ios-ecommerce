import ECommerceDomain

public actor DefaultProductRepository: ProductRepository {
    private let client: ProductAPIClient
    private let cache: any ProductCache

    public init(client: ProductAPIClient, cache: any ProductCache) {
        self.client = client
        self.cache = cache
    }

    public func fetchProducts(page: Int, pageSize: Int) async throws -> [Product] {
        let key = "products-page-\(page)-size-\(pageSize)"
        let cached = await cache.products(for: key)
        do {
            let response = try await client.fetchProducts(page: page, pageSize: pageSize)
            await cache.save(response.products, for: key)
            return response.products
        } catch {
            if let cached { return cached }
            throw error
        }
    }

    public func clearCache() async {
        await cache.removeAll()
    }
}
