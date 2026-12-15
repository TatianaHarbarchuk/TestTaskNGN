import SwiftUI

struct ProductCardView: View {
    let product: Product
    let isSelected: Bool
    var verticalPadding: CGFloat = 12
    let onTap: () -> Void

    var body: some View {
        Button(action: onTap) {
            HStack {
                HStack(spacing: 8) {
                    Image(isSelected ? .selectorChecked : .selectorEmpty)

                    VStack(alignment: .leading, spacing: 2) {
                        HStack(spacing: 8) {
                            Text(product.title)
                                .font(.system(size: 17, weight: .semibold))
                                .foregroundStyle(Color.textPrimary)
                            if product.isBestValue {
                                bestValueChip
                            }
                        }
                        detailsRow
                    }
                }

                Spacer(minLength: 8)

                Text(product.price)
                    .font(.system(size: 17, weight: .semibold))
                    .foregroundStyle(Color.textPrimary)
            }
            .padding(.horizontal, 12)
            .padding(.vertical, verticalPadding)
            .background(.white, in: .rect(cornerRadius: 12))
            .overlay {
                RoundedRectangle(cornerRadius: 12)
                    .strokeBorder(Color.accentBlue, lineWidth: isSelected ? 2 : 0)
            }
            .contentShape(.rect)
        }
        .buttonStyle(.plain)
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }

    private var bestValueChip: some View {
        Text("Best value")
            .font(.system(size: 10, weight: .semibold))
            .textCase(.uppercase)
            .foregroundStyle(.white)
            .padding(.horizontal, 8)
            .padding(.vertical, 2)
            .background(Color.successGreen, in: .rect(cornerRadius: 6))
    }

    private var detailsRow: some View {
        HStack(spacing: 8) {
            Text(product.details)
            if let savings = product.savings {
                Image(.priceDivider)
                Text(savings)
            }
        }
        .font(.system(size: 13))
        .foregroundStyle(Color.textSecondary)
        .lineLimit(1)
    }
}

#Preview {
    VStack(spacing: 8) {
        ProductCardView(product: .yearly, isSelected: false, onTap: {})
        ProductCardView(product: .monthly, isSelected: true, onTap: {})
    }
    .padding()
    .background(Color.appBackground)
}
