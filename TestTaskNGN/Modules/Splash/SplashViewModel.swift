import Foundation
import Observation

@Observable
final class SplashViewModel {
    @ObservationIgnored private let onFinish: () -> Void
    @ObservationIgnored private let productsService: ProductsServiceProtocol
    @ObservationIgnored private let minimumDuration: Duration
    @ObservationIgnored private var didStart = false

    init(
        productsService: ProductsServiceProtocol,
        minimumDuration: Duration = .seconds(3),
        onFinish: @escaping () -> Void
    ) {
        self.productsService = productsService
        self.minimumDuration = minimumDuration
        self.onFinish = onFinish
    }

    func start() async {
        guard !didStart else { return }
        didStart = true

        let clock = ContinuousClock()
        let startedAt = clock.now
        await productsService.loadProducts()
        try? await Task.sleep(until: startedAt + minimumDuration, clock: clock)

        onFinish()
    }
}
