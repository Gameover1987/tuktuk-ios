import ProjectDescription

public extension TargetScript {
    static func swiftLint() -> TargetScript {
        .post(
            script: "$SRCROOT/scripts/build_phases/swiftLint.sh",
            name: "SwiftLint",
            basedOnDependencyAnalysis: false
        )
    }
    
    static func needle() -> TargetScript {
        .post(
            script: "$SRCROOT/scripts/build_phases/needle.sh",
            name: "Needle"
        )
    }

    static func swiftFormat() -> TargetScript {
        .post(
            script: "$SRCROOT/scripts/build_phases/swiftFormat.sh",
            name: "SwiftFormat",
            basedOnDependencyAnalysis: false
        )
    }
}