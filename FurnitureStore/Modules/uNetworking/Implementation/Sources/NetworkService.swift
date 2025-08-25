import Foundation
import NetworkingInterface
import UtilsInterface

// MARK: - Network Service
public final class NetworkService: NetworkServiceProtocol {
    private let session: NetworkSessionProtocol
    private let logger: LoggerProtocol

    public init(session: NetworkSessionProtocol = NetworkSession(), logger: LoggerProtocol) {
        self.session = session
        self.logger = logger
    }

    public func request<R: RequestProtocol>(_ request: R) async throws -> R.ResponseType {
        let urlRequest = try request.asURLRequest()
        logger.info("[NetworkService] request -> \(urlRequest.description)")

        let (data, response) = try await session.data(for: urlRequest)

        guard let httpResponse = response as? HTTPURLResponse,
              (200...299).contains(httpResponse.statusCode) else {
            let statusCode = (response as? HTTPURLResponse)?.statusCode ?? 0
            throw NetworkError.requestFailed(statusCode: statusCode)
        }

        logger.info("[NetworkService] status code -> \(httpResponse.statusCode)")

        do {
            let decoder = JSONDecoder()
            decoder.keyDecodingStrategy = .convertFromSnakeCase
            return try decoder.decode(R.ResponseType.self, from: data)
        } catch let error {
            logger.severe("[NetworkService] failed to decode response -> \(response.description)")
            throw NetworkError.decodingFailed(error: error)
        }
    }
}
