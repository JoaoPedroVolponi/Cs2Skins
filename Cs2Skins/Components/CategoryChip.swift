import SwiftUI

struct CategoryChip: View {
    let title: String
    let isSelected: Bool

    var body: some View {
        Text(title)
            .font(.system(size: 13, weight: .semibold))
            .foregroundColor(isSelected ? .appBackground : .appMuted)
            .padding(.horizontal, 16)
            .padding(.vertical, 9)
            .background(isSelected ? Color.appAccent : Color.appSurface)
            .clipShape(Capsule())
    }
}
