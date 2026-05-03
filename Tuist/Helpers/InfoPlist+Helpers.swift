import ProjectDescription

extension InfoPlist {
    static let tukTukInfoPlist = InfoPlist.dictionary([
        "CADisableMinimumFrameDurationOnPhone": .boolean(true),
        "CFBundleDevelopmentRegion": .string("$(DEVELOPMENT_LANGUAGE)"),
        "CFBundleDisplayName": .string("$(APP_DISPLAY_NAME)"),   
        "CFBundleExecutable": .string("$(EXECUTABLE_NAME)"),
        "CFBundleIdentifier": .string("$(PRODUCT_BUNDLE_IDENTIFIER)"),
        "CFBundleInfoDictionaryVersion": .string("6.0"),
        "CFBundlePackageType": .string("$(PRODUCT_BUNDLE_PACKAGE_TYPE)"),
        "CFBundleShortVersionString": .string("$(MARKETING_VERSION)"),
        "CFBundleVersion": .string("$(CURRENT_PROJECT_VERSION)"),
        "Configuration": .string("$(CONFIGURATION)"),
        "ITSAppUsesNonExemptEncryption": .boolean(false),
        "LSRequiresIPhoneOS": .boolean(true),
        "NSCameraUsageDescription": .string("Приложение TukTuk использует камеру для фото и прикрепления изображений к вашим сообщениям"),
        "NSFaceIDUsageDescription": .string("Приложение TukTuk требует FaceID для простой аутентификации"),
        "NSLocationAlwaysAndWhenInUseUsageDescription": .string("Приложение TukTuk позволяет делится геопозицией"),
        "NSLocationWhenInUseUsageDescription": .string("Приложение TukTuk позволяет делится геопозицией"),
        "UIBackgroundModes": .array([
            .string("location"),
            .string("remote-notification"),
            .string("fetch"),
            .string("processing"),
        ]),
        "UILaunchStoryboardName": .string("LaunchScreen"),
        "UIRequiredDeviceCapabilities": .array([
            .string("armv7"),
            .string("gps"),
            .string("location-services"),
        ]),
        "UISupportedInterfaceOrientations": .array([
            .string("UIInterfaceOrientationPortrait"),
        ]),
        "UISupportedInterfaceOrientations~ipad": .array([
            .string("UIInterfaceOrientationPortrait"),
            .string("UIInterfaceOrientationPortraitUpsideDown"),
            .string("UIInterfaceOrientationLandscapeLeft"),
            .string("UIInterfaceOrientationLandscapeRight"),
        ]),
        "UIViewEdgeAntialiasing": .boolean(false)
    ])
}