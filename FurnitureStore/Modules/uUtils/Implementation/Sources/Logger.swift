import UtilsInterface

public struct Logger: LoggerProtocol {

    public init() {}

    public func info(_ message: String) {
        debugPrint(message)
    }

    public func warning(_ message: String) {
        debugPrint("⚠️ \(message)")
    }

    public func fine(_ message: String) {
        debugPrint("✅ \(message)")
    }

    public func severe(_ message: String) {
        debugPrint("‼️ \(message)")
    }
}
