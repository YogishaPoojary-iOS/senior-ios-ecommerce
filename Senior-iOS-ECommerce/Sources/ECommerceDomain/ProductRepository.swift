public protocol ProductRepository: Sendable {
    func fetchProducts(page: Int, pageSize: Int) async throws -> [Product]
}
