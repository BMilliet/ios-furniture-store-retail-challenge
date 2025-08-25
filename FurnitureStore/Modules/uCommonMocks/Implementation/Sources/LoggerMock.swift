@testable import UtilsInterface

final class LoggerMock: LoggerProtocol {
    func fine(_ message: String) {}
    func severe(_ message: String) {}
    func warning(_ message: String) {}
    func info(_ message: String) {}
}
