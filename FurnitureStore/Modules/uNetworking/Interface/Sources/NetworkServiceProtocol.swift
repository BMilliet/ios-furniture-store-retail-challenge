import Foundation

// MARK: - Network Service Protocol
public protocol NetworkServiceProtocol {
    func request<R: RequestProtocol>(_ request: R) async throws -> R.ResponseType
}

// MARK: - Network Error
public enum NetworkError: Error {
    case invalidURL
    case requestFailed(statusCode: Int)
    case decodingFailed(error: Error)
    case unknownError

    var localizedDescription: String {
        switch self {
        case .invalidURL: return "Invalid URL."
        case .requestFailed(let statusCode): return "Failed request with status code: \(statusCode)."
        case .decodingFailed: return "Decode failed."
        case .unknownError: return "Unexpectad error."
        }
    }
}
