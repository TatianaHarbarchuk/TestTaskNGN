import SwiftUI

struct MainView: View {
    @State private var viewModel: MainViewModel

    init(viewModel: MainViewModel) {
        _viewModel = State(initialValue: viewModel)
    }

    var body: some View {
        VStack(spacing: 24) {
            Text("Premium Bricks")
                .font(.system(size: 28, weight: .bold))
                .foregroundStyle(Color.textTitle)
                .frame(maxWidth: .infinity, alignment: .leading)

            HStack(spacing: 12) {
                Image(systemName: viewModel.isPremium ? "checkmark.seal.fill" : "lock.fill")
                    .font(.system(size: 24))
                    .foregroundStyle(viewModel.isPremium ? Color.successGreen : Color.accentBlue)

                VStack(alignment: .leading, spacing: 2) {
                    Text(viewModel.statusTitle)
                        .font(.system(size: 17, weight: .semibold))
                        .foregroundStyle(Color.textPrimary)
                    Text(viewModel.statusSubtitle)
                        .font(.system(size: 15))
                        .foregroundStyle(Color.textSecondary)
                }
                Spacer(minLength: 0)
            }
            .padding(16)
            .background(.white, in: .rect(cornerRadius: 12))

            Spacer()

            Button("Open Paywall", action: viewModel.openPaywall)
                .buttonStyle(.primary)
        }
        .padding(16)
        .background(Color.appBackground.ignoresSafeArea())
    }
}

#Preview {
    MainView(viewModel: MainViewModel(purchaseService: PurchaseService(), onOpenPaywall: {}))
}
