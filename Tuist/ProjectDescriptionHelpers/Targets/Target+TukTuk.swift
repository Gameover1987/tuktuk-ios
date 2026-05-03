import ProjectDescription

public extension Target {
    static let tukTuk: Target = .target(
        name: Constants.TargetName.tukTuk,
        destinations: .iOS,
        product: .app,
        bundleId: Constants.BundleIdentifier.tukTuk,
        deploymentTargets: .iOS("16.0"),
        infoPlist: .tukTukInfoPlist,
        sources: .paths([
            "Demo/TukTuk/**",
        ]),
        resources: .resources([
            "Demo/TukTuk/Resources/**",
        ]),
        entitlements: .tukTukEntitlements,
        scripts: [
            TargetScript.needle(),
            TargetScript.swiftFormat(),
            TargetScript.swiftLint()
        ],
        dependencies: [
            .package(product: "TukTukMain"),
        ],
        settings: .settings(
            base: SettingsDictionary()
                .appIcon(named: Constants.AppIcon.tukTuk)
                .apsEnvironment("development")
                .swiftVersion("5.9"),
            configurations: [
                .debug(
                    settings: SettingsDictionary()
                        .swiftActiveCompilationConditions([
                            "DEBUG",
                        ])
                        .swiftCompilationMode(.singlefile)
                        .swiftOptimizationLevel(.oNone)
                        .developmentTeam(Constants.developmentTeam)
                        .appBundleID(Constants.BundleIdentifier.tukTuk)
                ),
            ]
        )
    )
}
