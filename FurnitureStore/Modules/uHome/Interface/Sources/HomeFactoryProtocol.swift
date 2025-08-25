import SwiftUI
import NetworkingInterface
import UtilsInterface

public protocol HomeFactoryProtocol {
    func makeHome(network: NetworkServiceProtocol, logger: LoggerProtocol) -> any View
}
