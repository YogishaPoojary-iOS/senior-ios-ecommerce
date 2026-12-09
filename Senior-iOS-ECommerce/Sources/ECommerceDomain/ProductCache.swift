public protocol ProductCache: Sendable {
    func products(for key: String) async -> [Product]?
    func save(_ products: [Product], for key: String) async
    func removeAll() async
}
