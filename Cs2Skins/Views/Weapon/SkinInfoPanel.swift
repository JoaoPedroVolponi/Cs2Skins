import SwiftUI

struct SkinInfoPanel: View {
    let skin: Skin
    let position: Int
    let total: Int
    @EnvironmentObject private var store: SkinsStore

    var body: some View {
        VStack(spacing: 10) {
            Text("\(position) / \(total)")
                .font(.system(size: 12))
                .foregroundColor(.appMuted)

            Text(skin.shortName)
                .font(.system(size: 22, weight: .bold))
                .foregroundColor(.white)
                .multilineTextAlignment(.center)
                .lineLimit(2)

            Text(skin.collectionName)
                .font(.system(size: 13))
                .foregroundColor(.appMuted)

            RarityLabel(
                colorHex: skin.rarityColorHex,
                text: "\(skin.rarityName) · \(skin.exteriorName)"
            )

            HStack(spacing: 14) {
                Text(skin.displayPrice)
                    .font(.system(size: 17, weight: .bold))
                    .foregroundColor(.white)

                Button {
                    store.toggleFavorite(skin)
                } label: {
                    Image(systemName: store.isFavorite(skin) ? "heart.fill" : "heart")
                        .font(.system(size: 17))
                        .foregroundColor(store.isFavorite(skin) ? .appAccent : .appMuted)
                }
                .buttonStyle(.plain)
            }
            .padding(.top, 2)
        }
        .frame(maxWidth: .infinity)
        .padding(.horizontal, 20)
        .animation(.easeInOut(duration: 0.15), value: position)
    }
}
