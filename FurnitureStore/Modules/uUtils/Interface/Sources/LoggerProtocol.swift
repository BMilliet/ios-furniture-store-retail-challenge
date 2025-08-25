public protocol LoggerProtocol {
    func info(_ message: String)
    func warning(_ message: String)
    func fine(_ message: String)
    func severe(_ message: String)
}
