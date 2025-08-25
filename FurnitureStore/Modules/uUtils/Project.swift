import ProjectDescription
import ProjectDescriptionHelpers

let project = Project(
    name: Feature.Utils.rawValue,
    targets: [
        .feature(
            interface: .Utils
        ),
        .feature(
            implementation: .Utils,
            dependencies: [
                .interface(.Utils)
            ]
        )
    ]
)
