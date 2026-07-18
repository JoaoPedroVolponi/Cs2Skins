import SwiftUI

extension Color {
    static let appBackground = Color(hex: "#0B0F14")
    static let appSurface = Color(hex: "#161B22")
    static let appSurface2 = Color(hex: "#1D232B")
    static let appMuted = Color(hex: "#8A939E")
    static let appAccent = Color(hex: "#F28C28")

    init(hex: String) {
        let cleaned = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var value: UInt64 = 0
        Scanner(string: cleaned).scanHexInt64(&value)
        self.init(
            red: Double((value >> 16) & 0xFF) / 255,
            green: Double((value >> 8) & 0xFF) / 255,
            blue: Double(value & 0xFF) / 255
        )
    }
}
