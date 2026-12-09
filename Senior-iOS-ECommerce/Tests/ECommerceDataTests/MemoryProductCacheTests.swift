import XCTest
import ECommerceDomain
@testable import ECommerceData

final class MemoryProductCacheTests: XCTestCase {
    func testSaveAndReadProducts() async {
        let cache = MemoryProductCache()
        let products = [
            Product(
                id: 7,
                title: "Headphones",
                description: "Wireless",
                price: 49.5,
                category: "electronics",
                thumbnail: nil
            )
        ]

        await cache.save(products, for: "page-0")
        let result = await cache.products(for: "page-0")

        XCTAssertEqual(result, products)
    }

    func testRemoveAllClearsCache() async {
        let cache = MemoryProductCache()
        await cache.save([], for: "page-0")
        await cache.removeAll()

        let result = await cache.products(for: "page-0")
        XCTAssertNil(result)
    }
}
