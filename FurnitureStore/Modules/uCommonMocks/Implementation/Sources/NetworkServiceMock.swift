@testable import NetworkingInterface

final class NetworkServiceMock: NetworkServiceProtocol {
    var mockResult: Any?
    var mockError: Error?
    var lastRequest: Any?
    var requestCallCount = 0

    func request<R: RequestProtocol>(_ request: R) async throws -> R.ResponseType {
        requestCallCount += 1
        lastRequest = request

        if let error = mockError {
            throw error
        }

        guard let result = mockResult as? R.ResponseType else {
            throw NetworkError.unknownError
        }

        return result
    }
}
