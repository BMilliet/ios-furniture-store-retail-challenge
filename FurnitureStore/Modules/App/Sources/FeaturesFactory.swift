import SwiftUI
import Home
import Networking
import Utils

enum FeaturesFactory {
    
    @MainActor
    static func makeHome() -> AnyView {
        let logger = Logger()
        let network = NetworkService(logger: logger)
        let homeFactory = HomeFactory()

        return AnyView(
            homeFactory
                .makeHome(
                    network: network,
                    logger: logger
                )
        )
    }
}
