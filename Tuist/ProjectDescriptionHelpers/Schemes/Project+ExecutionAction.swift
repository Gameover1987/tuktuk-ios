import ProjectDescription

extension ProjectDescription.ExecutionAction {
 static func needle(_ target: TargetReference) -> ProjectDescription.ExecutionAction {
        .executionAction(
            title: "Needle",
            scriptText: "$SRCROOT/scripts/build_phases/needle.sh",
            target: target
        )
    }

    static func swiftFormat(_ target: TargetReference) -> ProjectDescription.ExecutionAction {
        .executionAction(
            title: "SwifFormat",
            scriptText: "$SRCROOT/scripts/build_phases/swiftFormat.sh",
            target: target
        )
    }
    static func swiftLint(_ target: TargetReference) -> ProjectDescription.ExecutionAction {
        .executionAction(
            title: "SwiftGen",
            scriptText: "$SRCROOT/scripts/build_phases/swiftLint.sh",
            target: target
        )
    }
}