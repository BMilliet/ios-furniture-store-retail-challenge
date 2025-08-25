import ProjectDescription
import ProjectDescriptionHelpers

let project = Project(
    name: Feature.App.rawValue,
    targets: [
        .makeApp(
            name: "FurnitureStore",
            sources: [
                "Sources"
            ],
            dependencies: [
                .interface(.Home),
                .implementation(.Home),
                .interface(.Networking),
                .implementation(.Networking),
                .interface(.Utils),
                .implementation(.Utils),
            ]
        )
    ]
)
