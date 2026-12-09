import Foundation

/// A platform-independent product entity.
public struct Product: Codable, Identifiable, Hashable, Sendable {
    public let id: Int
    public let title: String
    public let description: String
    public let price: Double
    public let category: String
    public let thumbnail: URL?

    public init(
        id: Int,
        title: String,
        description: String,
        price: Double,
        category: String,
        thumbnail: URL?
    ) {
        self.id = id
        self.title = title
        self.description = description
        self.price = price
        self.category = category
        self.thumbnail = thumbnail
    }
}
