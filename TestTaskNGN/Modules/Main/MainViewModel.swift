import Foundation
import Observation

@Observable
final class MainViewModel {
    @ObservationIgnored private let purchaseService: PurchaseServiceProtocol
    @ObservationIgnored private let onOpenPaywall: () -> Void

    init(
        purchaseService: PurchaseServiceProtocol,
        onOpenPaywall: @escaping () -> Void
    ) {
        self.purchaseService = purchaseService
        self.onOpenPaywall = onOpenPaywall
    }

    var isPremium: Bool { purchaseService.isPremium }

    var statusTitle: String { isPremium ? "Premium is active" : "Free plan" }

    var statusSubtitle: String {
        isPremium
            ? "Your monthly LEGO crate is on its way."
            : "Unlock curated crates and exclusive build guides."
    }

    func openPaywall() {
        onOpenPaywall()
    }
}
