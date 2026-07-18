import SwiftUI

struct WeaponCard: View {
    let weapon: Weapon

    var body: some View {
        VStack(spacing: 12) {
            RemoteImage(url: weapon.imageURL)
                .frame(height: 90)
                .frame(maxWidth: .infinity)

            VStack(spacing: 4) {
                Text(weapon.name)
                    .font(.system(size: 14, weight: .bold))
                    .foregroundColor(.white)
                    .lineLimit(1)

                Text(weapon.skinCount == 1 ? "1 skin" : "\(weapon.skinCount) skins")
                    .font(.system(size: 12))
                    .foregroundColor(.appMuted)
            }
        }
        .padding(16)
        .frame(maxWidth: .infinity)
        .cardSurface(cornerRadius: 18)
    }
}
