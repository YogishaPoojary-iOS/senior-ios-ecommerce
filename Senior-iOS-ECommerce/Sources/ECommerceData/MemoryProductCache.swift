import ECommerceDomain

/// Actor isolation protects the dictionary from concurrent access.
public actor MemoryProductCache: ProductCache {
    private var storage: [String: [Product]] = [:]

    public init() {}

    public func products(for key: String) async -> [Product]? {
        storage[key]
    }

    public func save(_ products: [Product], for key: String) async {
        storage[key] = products
    }

    public func removeAll() async {
        storage.removeAll()
    }
}
