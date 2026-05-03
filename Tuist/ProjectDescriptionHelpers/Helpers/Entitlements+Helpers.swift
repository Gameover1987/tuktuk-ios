import ProjectDescription

extension Entitlements {
    static let tukTukEntitlements = Entitlements.dictionary([
        "aps-environment": .string("$(APS_ENVIRONMENT)")
    ])
}