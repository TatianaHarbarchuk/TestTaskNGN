import Foundation

struct Product: Identifiable, Hashable {
    let id: String
    let title: String
    let price: String
    let details: String
    let savings: String?
    let isBestValue: Bool
    let hasFreeTrial: Bool
}

extension Product {
    static let yearly = Product(
        id: "com.premiumbricks.subscription.yearly",
        title: "Yearly",
        price: "$129.99",
        details: "$10.83 / month",
        savings: "Save 30%",
        isBestValue: true,
        hasFreeTrial: false
    )

    static let monthly = Product(
        id: "com.premiumbricks.subscription.monthly",
        title: "Monthly",
        price: "$14.99",
        details: "7-day free trial, then billed monthly",
        savings: nil,
        isBestValue: false,
        hasFreeTrial: true
    )
}
