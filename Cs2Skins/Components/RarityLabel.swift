import SwiftUI

struct RarityLabel: View {
    let colorHex: String
    let text: String
    var dotSize: CGFloat = 8
    var fontSize: CGFloat = 13

    var body: some View {
        HStack(spacing: 6) {
            Circle()
                .fill(Color(hex: colorHex))
                .frame(width: dotSize, height: dotSize)

            Text(text)
                .font(.system(size: fontSize))
                .foregroundColor(.appMuted)
        }
    }
}
