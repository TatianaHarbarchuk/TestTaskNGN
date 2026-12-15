import Foundation
import Observation

enum RestoreResult {
    case restored
    case nothingToRestore
}

protocol PurchaseServiceProtocol: AnyObject {
    var isPremium: Bool { get }
    func purchase(_ product: Product) async throws(PurchaseError)
    func restorePurchases() async throws(PurchaseError) -> RestoreResult
}

@Observable
final class PurchaseService: PurchaseServiceProtocol {
    private(set) var isPremium = false

    @ObservationIgnored private let isPurchaseSuccessful = true
    @ObservationIgnored private let delay: Duration = .seconds(1.5)

    func purchase(_ product: Product) async throws(PurchaseError) {
        print("[Purchase] Buying \(product.id)")
        try? await Task.sleep(for: delay)
        guard isPurchaseSuccessful else {
            print("[Purchase] Failed")
            throw .unknown
        }
        isPremium = true
        print("[Purchase] Success")
    }

    func restorePurchases() async throws(PurchaseError) -> RestoreResult {
        print("[Purchase] Restoring")
        try? await Task.sleep(for: delay)
        let result: RestoreResult = isPremium ? .restored : .nothingToRestore
        print("[Purchase] Restore result: \(result)")
        return result
    }
}
