import SwiftUI
import Home
import Networking
import Utils

@main
struct FurnitureStoreApp: App {
    var body: some Scene {
        WindowGroup {
            FeaturesFactory.makeHome()
        }
    }
}
