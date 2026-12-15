import SwiftUI

extension Color {
    static let appBackground = Color(hex: 0xF2F2F7)
    static let accentBlue = Color(hex: 0x007AFF)
    static let successGreen = Color(hex: 0x34C759)
    static let textTitle = Color(hex: 0x212121)
    static let textPrimary = Color(hex: 0x0C0C0D)
    static let textSecondary = Color(hex: 0x767C89)
}

extension Color {
    init(hex: UInt32, opacity: Double = 1) {
        self.init(
            .sRGB,
            red: Double((hex >> 16) & 0xFF) / 255,
            green: Double((hex >> 8) & 0xFF) / 255,
            blue: Double(hex & 0xFF) / 255,
            opacity: opacity
        )
    }
}
