import Foundation
import ProjectDescription

public extension Dictionary where Key == String, Value == ProjectDescription.SettingValue {

    /// Sets `"IPHONEOS_DEPLOYMENT_TARGET"` to given `target`.
    func deploymentTargetForIos(_ target: Double) -> ProjectDescription.SettingsDictionary {
        rewrite(.string("\(target)"), for: "IPHONEOS_DEPLOYMENT_TARGET")
    }

    /// Sets `"DEVELOPMENT_TEAM"` to given `value`.
    func developmentTeam(_ value: String) -> ProjectDescription.SettingsDictionary {
        rewrite(.string(value), for: "DEVELOPMENT_TEAM")
    }

    /// Sets `"ASSETCATALOG_COMPILER_APPICON_NAME"` to given `value`.
    func appIcon(named imageName: String) -> ProjectDescription.SettingsDictionary {
        rewrite(.string(imageName), for: "ASSETCATALOG_COMPILER_APPICON_NAME")
    }

    /// Sets `"APS_ENVIRONMENT"` to given `key`.
    func apsEnvironment(_ key: String) -> ProjectDescription.SettingsDictionary {
        rewrite(.string(key), for: "APS_ENVIRONMENT")
    }

     /// Sets `"PRODUCT_BUNDLE_IDENTIFIER"` to given `value`.
    func appBundleID(_ value: String) -> ProjectDescription.SettingsDictionary {
        rewrite(.string(value), for: "PRODUCT_BUNDLE_IDENTIFIER")
    }
    
    /// Sets `"PROVISIONING_PROFILE_SPECIFIER"` to given `value`.
    func provisioningProfileSpecifier(_ value: String) -> ProjectDescription.SettingsDictionary {
        rewrite(.string(value), for: "PROVISIONING_PROFILE_SPECIFIER")
    }

     /// Sets `"APP_DISPLAY_NAME"` to given `value`.
    func appDisplayName(_ value: String) -> ProjectDescription.SettingsDictionary {
        rewrite(.string(value), for: "APP_DISPLAY_NAME")
    }
}

// MARK: - Dictionary + String && ProjectDescription.SettingValue

private extension Dictionary where Key == String, Value == ProjectDescription.SettingValue {
    func rewrite(_ value: Value, for key: Key) -> SettingsDictionary {
        var copy = self
        copy.updateValue(value, forKey: key)

        return copy
    }
}
