import SwiftUI

@MainActor
struct ScreenFactory {
    let dependencies: AppDependencies

    func makeSplash(onFinish: @escaping () -> Void) -> SplashView {
        SplashView(
            viewModel: SplashViewModel(
                productsService: dependencies.productsService,
                onFinish: onFinish
            )
        )
    }

    func makePaywall(onFinish: @escaping (PaywallResult) -> Void) -> PaywallView {
        PaywallView(
            viewModel: PaywallViewModel(
                products: dependencies.productsService.products,
                purchaseService: dependencies.purchaseService,
                onFinish: onFinish
            )
        )
    }

    func makeMain(onOpenPaywall: @escaping () -> Void) -> MainView {
        MainView(
            viewModel: MainViewModel(
                purchaseService: dependencies.purchaseService,
                onOpenPaywall: onOpenPaywall
            )
        )
    }
}
