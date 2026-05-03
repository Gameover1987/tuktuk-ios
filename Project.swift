import ProjectDescription
import ProjectDescriptionHelpers

let baseSettings: SettingsDictionary = .init()
    .deploymentTargetForIos(17)
    .currentProjectVersion("$(OZ_BUILD_NUMBER)")
    .marketingVersion("$(OZ_VERSION_NUMBER)")
    //.developmentTeam("$(OZ_DEVELOPMENT_TEAM)")
    .otherLinkerFlags(["-ObjC"])
    .swiftOptimizationLevel(.o)

let project = Project(
    name: Constants.projectName,
    options: .options(
        automaticSchemesOptions: .disabled,
        disableBundleAccessors: true,
        disableSynthesizedResourceAccessors: true
    ),
    packages: [
        .local(path: .relativeToRoot(".")),
    ],
    settings: .settings(
        base: baseSettings,
        configurations: [
            .debug(
                settings: SettingsDictionary()
                    .debugInformationFormat(.dwarf)
                    .appDisplayName("Tuk Tuk Debug")
            )
        ]
    ),
    targets: [
        .tukTuk
    ],
    schemes: Scheme.projectSchemes
)
