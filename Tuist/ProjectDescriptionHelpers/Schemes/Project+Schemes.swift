import ProjectDescription

public extension Scheme {
    static let projectSchemes: [Scheme] = [
        .scheme(
            name: Constants.SchemeName.tukTukDev,
            buildAction: .buildAction(
                targets: [
                    .target(Constants.TargetName.tukTuk),
                ]
            ),
            testAction: .testPlans(
                Constants.testPlans().map { .relativeToRoot($0) },
                configuration: .debug,
            ),
            runAction: .runAction(configuration: .debug),
            archiveAction: .archiveAction(configuration: .debug),
            profileAction: .profileAction(configuration: .debug)
        )
    ]
}
