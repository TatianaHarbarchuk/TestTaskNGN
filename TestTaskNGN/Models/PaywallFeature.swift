import SwiftUI

struct PaywallFeature: Identifiable {
    let id = UUID()
    let icon: ImageResource
    let title: String
    let subtitle: String
}

extension PaywallFeature {
    static let all: [PaywallFeature] = [
        PaywallFeature(icon: .featurePieces, title: "500+ curated pieces", subtitle: "Hand-picked for each build set"),
        PaywallFeature(icon: .featureShipping, title: "Free shipping, monthly", subtitle: "New crate at your door every month"),
        PaywallFeature(icon: .featureGuides, title: "Exclusive build guides", subtitle: "Step-by-step in the companion app"),
        PaywallFeature(icon: .featureCancel, title: "Cancel anytime", subtitle: "No questions, no fees")
    ]
}
