import Foundation

public enum ProductAPIError: Error {
    case invalidResponse
    case httpStatus(Int)
}

public actor ProductAPIClient {
    private let session: URLSession
    private let baseURL: URL

    public init(
        session: URLSession = .shared,
        baseURL: URL = URL(string: "https://dummyjson.com")!
    ) {
        self.session = session
        self.baseURL = baseURL
    }

    func fetchProducts(page: Int, pageSize: Int) async throws -> DummyJSONResponse {
        var components = URLComponents(
            url: baseURL.appending(path: "/products"),
            resolvingAgainstBaseURL: false
        )
        components?.queryItems = [
            URLQueryItem(name: "limit", value: String(pageSize)),
            URLQueryItem(name: "skip", value: String(page * pageSize))
        ]

        guard let url = components?.url else {
            throw ProductAPIError.invalidResponse
        }

        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        request.timeoutInterval = 20

        let (data, response) = try await session.data(for: request)
        guard let httpResponse = response as? HTTPURLResponse else {
            throw ProductAPIError.invalidResponse
        }
        guard (200...299).contains(httpResponse.statusCode) else {
            throw ProductAPIError.httpStatus(httpResponse.statusCode)
        }

        return try JSONDecoder().decode(DummyJSONResponse.self, from: data)
    }
}
