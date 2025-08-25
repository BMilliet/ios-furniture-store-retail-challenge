import Foundation
@testable import Networking
@testable import NetworkingInterface

final class NetworkSessionMock: NetworkSessionProtocol {
    private let data: Data?
    private let response: URLResponse?
    private let error: Error?

    init(data: Data? = nil, response: URLResponse? = nil, error: Error? = nil) {
        self.data = data
        self.response = response
        self.error = error
    }

    func data(for request: URLRequest) async throws -> (Data, URLResponse) {
        if let error = error {
            throw error
        }

        guard let data = data,
              let response = response else {
            throw NetworkError.unknownError
        }

        return (data, response)
    }
}
