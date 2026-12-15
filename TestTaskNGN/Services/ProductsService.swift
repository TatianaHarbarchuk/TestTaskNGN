import Foundation

protocol ProductsServiceProtocol: AnyObject {
    var products: [Product] { get }
    func loadProducts() async
}

final class ProductsService: ProductsServiceProtocol {
    private(set) var products: [Product] = []

    func loadProducts() async {
        try? await Task.sleep(for: .milliseconds(500))
        products = [.yearly, .monthly]
        print("[Products] Loaded \(products.count) products")
    }
}
