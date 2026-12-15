import CoreGraphics

struct PaywallLayout {
    let sectionSpacing: CGFloat
    let textSpacing: CGFloat
    let featureSpacing: CGFloat
    let productSpacing: CGFloat
    let purchaseSpacing: CGFloat
    let bottomSpacing: CGFloat
    let cardVerticalPadding: CGFloat
    let buttonHeight: CGFloat

    static let regular = PaywallLayout(
        sectionSpacing: 24,
        textSpacing: 20,
        featureSpacing: 12,
        productSpacing: 8,
        purchaseSpacing: 12,
        bottomSpacing: 16,
        cardVerticalPadding: 12,
        buttonHeight: 54
    )

    static let compact = PaywallLayout(
        sectionSpacing: 12,
        textSpacing: 12,
        featureSpacing: 6,
        productSpacing: 6,
        purchaseSpacing: 8,
        bottomSpacing: 8,
        cardVerticalPadding: 10,
        buttonHeight: 50
    )

    static func make(for screenHeight: CGFloat) -> PaywallLayout {
        screenHeight < 700 ? .compact : .regular
    }
}
