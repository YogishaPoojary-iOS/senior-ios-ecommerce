import Foundation
import ECommerceDomain

struct DummyJSONResponse: Decodable, Sendable {
    let products: [Product]
    let total: Int
    let skip: Int
    let limit: Int
}
