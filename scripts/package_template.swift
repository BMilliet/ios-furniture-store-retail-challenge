import ProjectDescription
import ProjectDescriptionHelpers

let project = Project(
    name: Feature._Name_.rawValue,
    targets: [
        .feature(
            interface: ._Name_
        ),
        .feature(
            implementation: ._Name_,
            dependencies: [
                .interface(._Name_),
            ]
        ),
        .test(
            implementation: ._Name_,
            dependencies: [
                .interface(._Name_)
            ]
        ),
    ]
)
