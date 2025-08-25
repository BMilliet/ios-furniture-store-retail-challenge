import ProjectDescription
import ProjectDescriptionHelpers

let project = Project(
    name: Feature.CommonMocks.rawValue,
    targets: [
        .feature(
            implementation: .CommonMocks,
            dependencies: [
                .interface(.Networking),
                .interface(.Utils),
            ]
        ),
    ]
)
