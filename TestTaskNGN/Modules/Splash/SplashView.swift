import SwiftUI

struct SplashView: View {
    @State private var viewModel: SplashViewModel

    init(viewModel: SplashViewModel) {
        _viewModel = State(initialValue: viewModel)
    }

    var body: some View {
        VStack(spacing: 0) {
            Spacer()

            Image(.paywallHeader)
                .resizable()
                .scaledToFit()
                .frame(maxWidth: 320)

            Text("Premium Bricks")
                .font(.system(size: 28, weight: .bold))
                .foregroundStyle(Color.textTitle)

            Spacer()

            BrickLoaderView()
                .padding(.bottom, 48)
        }
        .frame(maxWidth: .infinity)
        .background(Color.white.ignoresSafeArea())
        .task { await viewModel.start() }
    }
}

#Preview {
    SplashView(viewModel: SplashViewModel(productsService: ProductsService(), onFinish: {}))
}
