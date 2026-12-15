import SwiftUI

struct BrickLoaderView: View {
    private let colors: [Color] = [.accentBlue, Color(hex: 0x5AC8FA), .successGreen]

    var body: some View {
        TimelineView(.animation) { context in
            let time = context.date.timeIntervalSinceReferenceDate
            HStack(spacing: 10) {
                ForEach(colors.indices, id: \.self) { index in
                    brick(color: colors[index])
                        .offset(y: offset(time: time, index: index))
                }
            }
        }
        .frame(height: 40, alignment: .bottom)
        .accessibilityLabel("Loading")
    }

    private func brick(color: Color) -> some View {
        VStack(spacing: 0) {
            HStack(spacing: 4) {
                Capsule().frame(width: 6, height: 3)
                Capsule().frame(width: 6, height: 3)
            }
            RoundedRectangle(cornerRadius: 3)
                .frame(width: 22, height: 14)
        }
        .foregroundStyle(color)
    }

    private func offset(time: TimeInterval, index: Int) -> CGFloat {
        let period = 0.9
        let phase = (time / period - Double(index) * 0.15).truncatingRemainder(dividingBy: 1)
        guard phase > 0, phase < 0.5 else { return 0 }
        return -14 * sin(phase * 2 * .pi)
    }
}

#Preview {
    BrickLoaderView()
}
