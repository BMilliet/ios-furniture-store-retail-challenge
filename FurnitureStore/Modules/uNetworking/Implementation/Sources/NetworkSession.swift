import Foundation

public protocol NetworkSessionProtocol {
    func data(for request: URLRequest) async throws -> (Data, URLResponse)
}

public struct NetworkSession: NetworkSessionProtocol {
    public init() {}

    private let session: URLSession = .shared

    public func data(for request: URLRequest) async throws -> (Data, URLResponse) {
        try await session.data(for: request)
    }
}
