import Testing
import Foundation
@testable import Networking
@testable import NetworkingInterface
@testable import CommonMocks

// MARK: - Mock Types
private struct MockRequest: RequestProtocol {
    typealias ResponseType = MockResponse
    var path: String { "/test" }
    var method: HTTPMethod { .get }
}

private struct MockResponse: Codable {
    let message: String
}

@Test
func testNetworkServiceSuccess() async throws {
    // Given
    let mockResponse = MockResponse(message: "Success")
    let mockData = try JSONEncoder().encode(mockResponse)
    let mockHTTPResponse = HTTPURLResponse(
        url: URL(string: "http://localhost:8080/test")!,
        statusCode: 200,
        httpVersion: nil,
        headerFields: nil
    )!

    let session = NetworkSessionMock(data: mockData, response: mockHTTPResponse)
    let service = NetworkService(session: session, logger: LoggerMock())

    // When
    let result = try await service.request(MockRequest())

    // Then
    #expect(result.message == "Success")
}

@Test
func testNetworkServiceFailure() async {
    // Given
    let session = NetworkSessionMock(
        data: Data(),
        response: HTTPURLResponse(
            url: URL(string: "http://localhost:8080/test")!,
            statusCode: 404,
            httpVersion: nil,
            headerFields: nil
        )!
    )
    let service = NetworkService(session: session, logger: LoggerMock())

    // When/Then
    do {
        _ = try await service.request(MockRequest())
        #expect(Bool(false), "Should throw an error")
    } catch {
        #expect(error is NetworkError)
        if case NetworkError.requestFailed(statusCode: let code) = error {
            #expect(code == 404)
        } else {
            #expect(Bool(false), "Wrong error type")
        }
    }
}

@Test
func testNetworkServiceDecodingFailure() async {
    // Given
    let invalidData = "Invalid JSON".data(using: .utf8)!
    let session = NetworkSessionMock(
        data: invalidData,
        response: HTTPURLResponse(
            url: URL(string: "http://localhost:8080/test")!,
            statusCode: 200,
            httpVersion: nil,
            headerFields: nil
        )!
    )
    let service = NetworkService(session: session, logger: LoggerMock())

    // When/Then
    do {
        _ = try await service.request(MockRequest())
        #expect(Bool(false), "Should throw an error")
    } catch {
        #expect(error is NetworkError)
        if case NetworkError.decodingFailed = error {
            #expect(Bool(true))
        } else {
            #expect(Bool(false), "Wrong error type")
        }
    }
}
