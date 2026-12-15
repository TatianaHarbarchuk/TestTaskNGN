import SwiftUI

struct FeatureRowView: View {
    let feature: PaywallFeature

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Image(feature.icon)
                .accessibilityHidden(true)

            VStack(alignment: .leading, spacing: 0) {
                Text(feature.title)
                    .font(.system(size: 15, weight: .semibold))
                    .foregroundStyle(.black)
                Text(feature.subtitle)
                    .font(.system(size: 15))
                    .foregroundStyle(Color.textSecondary)
            }
        }
        .accessibilityElement(children: .combine)
    }
}
