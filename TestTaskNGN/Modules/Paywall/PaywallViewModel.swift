import Foundation
import Observation

enum PaywallResult {
    case closed
    case purchased
    case restored
}

@Observable
final class PaywallViewModel {
    enum Alert: Equatable {
        case termsOfUse
        case privacyPolicy
        case purchaseFailed(PurchaseError)
        case restoreFailed(PurchaseError)

        var title: String {
            switch self {
            case .termsOfUse: "Terms of Use"
            case .privacyPolicy: "Privacy Policy"
            case .purchaseFailed: "Purchase Failed"
            case .restoreFailed: "Restore Failed"
            }
        }

        var message: String {
            switch self {
            case .termsOfUse: "Here the Terms of Use page would open."
            case .privacyPolicy: "Here the Privacy Policy page would open."
            case .purchaseFailed(let error), .restoreFailed(let error): error.message
            }
        }
    }

    let products: [Product]
    let features = PaywallFeature.all
    var selectedProductID: Product.ID?
    private(set) var isProcessing = false
    var alert: Alert?

    @ObservationIgnored private let onFinish: (PaywallResult) -> Void
    @ObservationIgnored private let purchaseService: PurchaseServiceProtocol

    init(
        products: [Product],
        purchaseService: PurchaseServiceProtocol,
        onFinish: @escaping (PaywallResult) -> Void
    ) {
        self.products = products
        self.purchaseService = purchaseService
        self.onFinish = onFinish
        selectedProductID = products.first(where: \.hasFreeTrial)?.id ?? products.first?.id
    }

    var selectedProduct: Product? {
        products.first { $0.id == selectedProductID }
    }

    var purchaseButtonTitle: String {
        selectedProduct?.hasFreeTrial == true ? "Start Free Trial" : "Continue"
    }

    var canPurchase: Bool {
        selectedProduct != nil && !isProcessing
    }

    func select(_ product: Product) {
        guard !isProcessing else { return }
        selectedProductID = product.id
    }

    func purchase() async {
        guard canPurchase, let product = selectedProduct else { return }
        isProcessing = true
        do {
            try await purchaseService.purchase(product)
            onFinish(.purchased)
        } catch .cancelled {
        } catch {
            alert = .purchaseFailed(error)
        }
        isProcessing = false
    }

    func restore() async {
        guard !isProcessing else { return }
        isProcessing = true
        do {
            switch try await purchaseService.restorePurchases() {
            case .restored:
                onFinish(.restored)
            case .nothingToRestore:
                break
            }
        } catch {
            alert = .restoreFailed(error)
        }
        isProcessing = false
    }

    func close() {
        guard !isProcessing else { return }
        onFinish(.closed)
    }

    func showTerms() {
        print("[Paywall] Open Terms of Use")
        alert = .termsOfUse
    }

    func showPrivacyPolicy() {
        print("[Paywall] Open Privacy Policy")
        alert = .privacyPolicy
    }
}
