import ProjectDescription

public enum Constants {
    public static let projectName = "TukTuk"
    public static let developmentTeam = "TukTukTeam"
}

extension Constants {
    enum TargetName {
        static let tukTuk = "TukTuk"
    }
}

extension Constants {
    enum BundleIdentifier {
        public static let tukTuk = "ru.TukTuk"
    }
}

extension Constants {
    enum SchemeName {
        static let tukTukDev = "TukTuk"
    }
}

extension Constants {
    enum AppIcon {
        static let tukTuk = "AppIcon-Dev"
    }
}

extension Constants {
    static func testPlans() -> [String] {
        ["AggregatedTestPlan.xctestplan"]
    }
}

extension Constants {
    public enum Config {
        public static let path = "Configs/Debug/TukTukDebug.xcconfig"
    }
}