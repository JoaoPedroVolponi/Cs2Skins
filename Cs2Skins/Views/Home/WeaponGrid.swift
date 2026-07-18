import SwiftUI

struct WeaponGrid: View {
    let weapons: [Weapon]

    private let columns = [
        GridItem(.flexible(), spacing: 20),
        GridItem(.flexible(), spacing: 20),
    ]

    var body: some View {
        LazyVGrid(columns: columns, spacing: 20) {
            ForEach(weapons) { weapon in
                NavigationLink {
                    WeaponView(weapon: weapon)
                } label: {
                    WeaponCard(weapon: weapon)
                }
                .buttonStyle(.plain)
            }
        }
    }
}
