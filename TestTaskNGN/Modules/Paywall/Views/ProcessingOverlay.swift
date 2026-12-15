import SwiftUI

struct ProcessingOverlay: View {
    var body: some View {
        ZStack {
            Color.black.opacity(0.08)
                .ignoresSafeArea()
                .contentShape(.rect)

            ProgressView()
                .controlSize(.large)
                .tint(Color.accentBlue)
                .padding(24)
                .background(.regularMaterial, in: .rect(cornerRadius: 16))
        }
        .transition(.opacity)
        .accessibilityLabel("Processing")
    }
}
