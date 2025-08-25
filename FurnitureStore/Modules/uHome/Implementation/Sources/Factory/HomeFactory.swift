import SwiftUI
import HomeInterface
import NetworkingInterface
import UtilsInterface

public struct HomeFactory: @preconcurrency HomeFactoryProtocol {
    public init() {}

    @MainActor
    public func makeHome(network: NetworkServiceProtocol, logger: LoggerProtocol) -> any View {
        let repository = HomeRepository(networkService: network)
        let viewModel = HomeViewModel(repository: repository, logger: logger)
        let view = HomeView(viewModel: viewModel)
        return view
    }
}
