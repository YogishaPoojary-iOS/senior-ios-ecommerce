public struct FetchProductsUseCase: Sendable {
    private let repository: any ProductRepository

    public init(repository: any ProductRepository) {
        self.repository = repository
    }

    public func execute(page: Int, pageSize: Int = 20) async throws -> [Product] {
        guard page >= 0, pageSize > 0 else {
            throw ProductUseCaseError.invalidPagination
        }
        return try await repository.fetchProducts(page: page, pageSize: pageSize)
    }
}

public enum ProductUseCaseError: Error, Equatable {
    case invalidPagination
}
