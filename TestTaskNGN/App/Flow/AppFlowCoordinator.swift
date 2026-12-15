import Foundation
import Observation

enum PaywallSource: String, Identifiable {
    case onboarding
    case main

    var id: String { rawValue }
}

@Observable
@MainActor
final class AppFlowCoordinator {
    var currentState: AppFlowState = .launch
    var paywallSource: PaywallSource?
}

extension AppFlowCoordinator {
    func finishLaunch() {
        currentState = .main
        openPaywall(source: .onboarding)
    }
}

extension AppFlowCoordinator {
    func openPaywall(source: PaywallSource) {
        print("[Flow] Open paywall, source: \(source.rawValue)")
        paywallSource = source
    }

    func closePaywall() {
        paywallSource = nil
    }
}
