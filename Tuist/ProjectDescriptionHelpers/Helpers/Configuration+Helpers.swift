import ProjectDescription

public extension ConfigurationName {}

public extension Configuration {
    static func debug(
        settings: ProjectDescription.SettingsDictionary = [:],
        xcconfig: ProjectDescription.Path? = .path(Constants.Config.path)
    ) -> ProjectDescription.Configuration {
        .debug(name: .debug, settings: settings, xcconfig: xcconfig)
    }
}

