import SwiftUI

struct PaywallView: View {
    @State private var viewModel: PaywallViewModel

    init(viewModel: PaywallViewModel) {
        _viewModel = State(initialValue: viewModel)
    }

    var body: some View {
        GeometryReader { proxy in
            let layout = PaywallLayout.make(for: proxy.size.height)

            VStack(spacing: 0) {
                header
                content(layout: layout)
                    .padding(.bottom, proxy.safeAreaInsets.bottom == 0 ? 8 : 0)
            }
            .overlay(alignment: .topTrailing) { closeButton }
        }
        .background(Color.appBackground.ignoresSafeArea())
        .blur(radius: viewModel.isProcessing ? 3 : 0)
        .allowsHitTesting(!viewModel.isProcessing)
        .overlay {
            if viewModel.isProcessing {
                ProcessingOverlay()
            }
        }
        .animation(.easeInOut(duration: 0.2), value: viewModel.isProcessing)
        .alert(
            viewModel.alert?.title ?? "",
            isPresented: alertBinding,
            presenting: viewModel.alert,
            actions: { _ in Button("OK", role: .cancel) {} },
            message: { alert in Text(alert.message) }
        )
    }

    private var header: some View {
        Image(.paywallHeader)
            .resizable()
            .scaledToFit()
            .blendMode(.multiply)
            .padding(.horizontal, 8)
            .padding(.bottom, 8)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background {
                VStack(spacing: 0) {
                    Color.white
                    LinearGradient(
                        colors: [.white, .appBackground],
                        startPoint: .top,
                        endPoint: .bottom
                    )
                    .frame(height: 64)
                }
                .ignoresSafeArea(edges: .top)
            }
            .accessibilityHidden(true)
    }

    private var closeButton: some View {
        Button(action: viewModel.close) {
            Image(.closeButton)
        }
        .accessibilityLabel("Close")
        .padding(.trailing, 16)
    }

    private func content(layout: PaywallLayout) -> some View {
        VStack(spacing: layout.sectionSpacing) {
            VStack(spacing: layout.textSpacing) {
                titleSection
                featuresSection(layout: layout)
            }
            .padding(.horizontal, 28)

            VStack(spacing: layout.bottomSpacing) {
                VStack(spacing: layout.purchaseSpacing) {
                    productsSection(layout: layout)
                    purchaseSection(layout: layout)
                }
                .padding(.horizontal, 16)

                linksSection
            }
        }
        .fixedSize(horizontal: false, vertical: true)
    }

    private var titleSection: some View {
        VStack(spacing: 4) {
            Text("Premium Bricks")
                .font(.system(size: 22, weight: .bold))
                .foregroundStyle(Color.textTitle)
            Text("A curated crate of LEGO pieces, delivered to your door every month.")
                .font(.system(size: 15))
                .foregroundStyle(Color.textSecondary)
                .frame(maxWidth: 334)
        }
        .multilineTextAlignment(.center)
    }

    private func featuresSection(layout: PaywallLayout) -> some View {
        VStack(alignment: .leading, spacing: layout.featureSpacing) {
            ForEach(viewModel.features) { feature in
                FeatureRowView(feature: feature)
            }
        }
        .frame(width: 291, alignment: .leading)
    }

    private func productsSection(layout: PaywallLayout) -> some View {
        VStack(spacing: layout.productSpacing) {
            ForEach(viewModel.products) { product in
                ProductCardView(
                    product: product,
                    isSelected: product.id == viewModel.selectedProductID,
                    verticalPadding: layout.cardVerticalPadding,
                    onTap: { viewModel.select(product) }
                )
            }
        }
    }

    private func purchaseSection(layout: PaywallLayout) -> some View {
        VStack(spacing: 6) {
            Button(viewModel.purchaseButtonTitle) {
                Task { await viewModel.purchase() }
            }
            .buttonStyle(PrimaryButtonStyle(height: layout.buttonHeight))
            .disabled(!viewModel.canPurchase)

            Text("Auto-renews at the price above until canceled in Settings\nCancel at least 24h before renewal.")
                .font(.system(size: 12))
                .lineSpacing(1.5)
                .multilineTextAlignment(.center)
                .foregroundStyle(Color.textSecondary)
        }
    }

    private var linksSection: some View {
        HStack(spacing: 8) {
            linkButton("Restore Purchases") { Task { await viewModel.restore() } }
            linkButton("Terms of Use", action: viewModel.showTerms)
            linkButton("Privacy Policy", action: viewModel.showPrivacyPolicy)
        }
        .padding(.horizontal, 16)
    }

    private func linkButton(_ title: String, action: @escaping () -> Void) -> some View {
        Button(title, action: action)
            .font(.system(size: 13))
            .foregroundStyle(Color.accentBlue)
            .lineLimit(1)
            .padding(.horizontal, 8)
            .padding(.vertical, 4)
    }

    private var alertBinding: Binding<Bool> {
        Binding(
            get: { viewModel.alert != nil },
            set: { if !$0 { viewModel.alert = nil } }
        )
    }
}

#Preview("Paywall") {
    PaywallView(viewModel: PaywallViewModel(products: [.yearly, .monthly], purchaseService: PurchaseService(), onFinish: { _ in }))
}
