import SwiftUI

struct RootView: View {
    @Environment(\.dependencies) private var dependencies

    @State private var flowCoordinator = AppFlowCoordinator()

    var body: some View {
        @Bindable var bindableFlowCoordinator = flowCoordinator

        currentScreenView
            .environment(flowCoordinator)
            .fullScreenCover(item: $bindableFlowCoordinator.paywallSource) { _ in
                screenFactory.makePaywall(onFinish: { _ in
                    flowCoordinator.closePaywall()
                })
            }
    }
}

private extension RootView {
    var screenFactory: ScreenFactory {
        ScreenFactory(dependencies: dependencies)
    }

    @ViewBuilder
    var currentScreenView: some View {
        ZStack {
            switch flowCoordinator.currentState {
            case .launch:
                screenFactory.makeSplash(onFinish: {
                    flowCoordinator.finishLaunch()
                })
                .transition(.opacity)
            case .main:
                screenFactory.makeMain(onOpenPaywall: {
                    flowCoordinator.openPaywall(source: .main)
                })
                .transition(.opacity)
            }
        }
        .animation(.easeInOut(duration: 0.3), value: flowCoordinator.currentState)
    }
}
