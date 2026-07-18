import SwiftUI

struct WeaponView: View {
    let weapon: Weapon
    @EnvironmentObject private var store: SkinsStore
    @State private var selectedIndex = 0

    private var skins: [Skin] {
        store.skins(for: weapon)
    }

    private var currentSkin: Skin? {
        skins.indices.contains(selectedIndex) ? skins[selectedIndex] : nil
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            header

            if skins.isEmpty {
                Spacer()
                ProgressView()
                    .tint(.appMuted)
                    .frame(maxWidth: .infinity)
                Spacer()
            } else {
                SkinCarousel(skins: skins, selection: $selectedIndex)

                if let skin = currentSkin {
                    SkinInfoPanel(skin: skin, position: selectedIndex + 1, total: skins.count)
                }

                Spacer(minLength: 0)
            }
        }
        .background(Color.appBackground.ignoresSafeArea())
        .navigationBarTitleDisplayMode(.inline)
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(weapon.name)
                .font(.system(size: 28, weight: .bold))
                .foregroundColor(.white)

            Text(weapon.skinCount == 1 ? "1 skin" : "\(weapon.skinCount) skins")
                .font(.system(size: 13))
                .foregroundColor(.appMuted)
        }
        .padding(.horizontal, 20)
        .padding(.top, 8)
    }
}

#Preview {
    NavigationStack {
        WeaponView(weapon: .preview)
    }
    .environmentObject(SkinsStore())
    .preferredColorScheme(.dark)
}
