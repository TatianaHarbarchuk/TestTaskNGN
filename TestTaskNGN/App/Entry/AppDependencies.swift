import SwiftUI

struct AppDependencies {
    let productsService: ProductsServiceProtocol
    let purchaseService: PurchaseServiceProtocol

    static let live = AppDependencies(
        productsService: ProductsService(),
        purchaseService: PurchaseService()
    )
}

extension EnvironmentValues {
    @Entry var dependencies: AppDependencies = .live
}
