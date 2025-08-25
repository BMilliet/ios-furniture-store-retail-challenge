import Foundation
import ProjectDescription

private let rootPackagesName = "com.example."

private func makeBundleID(with addition: String) -> String {
    (rootPackagesName + addition).lowercased()
}

extension Target {
    public static func makeApp(
        name: String,
        sources: [BuildableFolder],
        dependencies: [TargetDependency]
    ) -> Target {
        Target.target(
            name: name,
            destinations: .iOS,
            product: .app,
            bundleId: makeBundleID(with: "app"),
            deploymentTargets: .iOS(iOSVersion),
            infoPlist: .extendingDefault(with: infoPlistExtension),
            buildableFolders: sources,
            dependencies: dependencies
        )
    }

    public static func makeFramework(
        name: String,
        sources: [BuildableFolder],
        dependencies: [TargetDependency] = [],
        resources: ResourceFileElements? = []
    ) -> Target {
        Target.target(
            name: name,
            destinations: .iOS,
            product: defaultPackageType,
            bundleId: makeBundleID(with: name + ".framework"),
            deploymentTargets: .iOS(iOSVersion),
            resources: resources,
            buildableFolders: sources,
            dependencies: dependencies
        )
    }

    private static func feature(
        implementation featureName: String,
        dependencies: [TargetDependency] = [],
        resources: ResourceFileElements? = []
    ) -> Target {
        makeFramework(
            name: featureName,
            sources: ["Implementation/Sources/"],
            dependencies: dependencies,
            resources: resources
        )
    }

    private static func feature(
        interface featureName: String,
        dependencies: [TargetDependency] = [],
        resources: ResourceFileElements? = []
    ) -> Target {
        makeFramework(
            name: featureName + "Interface",
            sources: ["Interface/Sources/"],
            dependencies: dependencies,
            resources: resources
        )
    }

    private static func test(
        name: String,
        basePath basePath: String,
        dependencies: [TargetDependency] = [],
        resources: ResourceFileElements? = []
    ) -> Target {
        let testDir = "\(basePath)/Tests/Sources"
        var allDependencies: [TargetDependency] = [.target(name: name)]
        allDependencies.append(contentsOf: dependencies)

        let testTarget = Target.target(
            name: "\(name)Tests",
            destinations: .iOS,
            product: .unitTests,
            bundleId: makeBundleID(with: "\(name)Tests"),
            deploymentTargets: .iOS(iOSVersion),
            infoPlist: .default,
            sources: ["\(basePath)/Tests/Sources/**"],
            dependencies: allDependencies
        )

        return testTarget
    }

    public static func feature(
        implementation featureName: Feature,
        dependencies: [TargetDependency] = [],
        resources: ResourceFileElements? = []
    ) -> Target {
        .feature(
            implementation: featureName.rawValue,
            dependencies: dependencies,
            resources: resources
        )
    }

    public static func feature(
        interface featureName: Feature,
        dependencies: [TargetDependency] = [],
        resources: ResourceFileElements? = []
    ) -> Target {
        .feature(
            interface: featureName.rawValue,
            dependencies: dependencies,
            resources: resources
        )
    }

    public static func test(
        interface featureName: Feature,
        dependencies: [TargetDependency] = [],
        resources: ResourceFileElements? = []
    ) -> Target {
        .test(
            name: featureName.rawValue,
            basePath: "Interface",
            dependencies: dependencies,
            resources: resources
        )
    }

    public static func test(
        implementation featureName: Feature,
        dependencies: [TargetDependency] = [],
        resources: ResourceFileElements? = []
    ) -> Target {
        .test(
            name: featureName.rawValue,
            basePath: "Implementation",
            dependencies: dependencies,
            resources: resources
        )
    }
}
