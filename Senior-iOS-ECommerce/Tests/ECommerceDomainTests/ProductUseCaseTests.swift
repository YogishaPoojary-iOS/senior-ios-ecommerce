import XCTest
@testable import ECommerceDomain

private struct StubProductRepository: ProductRepository {
    let result: [Product]

    func fetchProducts(page: Int, pageSize: Int) async throws -> [Product] {
        result
    }
}

final class ProductUseCaseTests: XCTestCase {
    func testUseCaseReturnsProductsFromRepository() async throws {
        let expected = [
            Product(
                id: 1,
                title: "Test phone",
                description: "A test product",
                price: 99,
                category: "electronics",
                thumbnail: nil
            )
        ]
        let useCase = FetchProductsUseCase(
            repository: StubProductRepository(result: expected)
        )

        let actual = try await useCase.execute(page: 0, pageSize: 20)

        XCTAssertEqual(actual, expected)
    }

    func testUseCaseRejectsNegativePage() async {
        let useCase = FetchProductsUseCase(
            repository: StubProductRepository(result: [])
        )

        do {
            _ = try await useCase.execute(page: -1)
            XCTFail("Expected invalid pagination error")
        } catch {
            XCTAssertEqual(error as? ProductUseCaseError, .invalidPagination)
        }
    }
}
