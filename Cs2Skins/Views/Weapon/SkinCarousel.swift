import SwiftUI

struct SkinCarousel: View {
    let skins: [Skin]
    @Binding var selection: Int

    var body: some View {
        TabView(selection: $selection) {
            ForEach(Array(skins.enumerated()), id: \.element.id) { index, skin in
                NavigationLink {
                    SkinDetailView(skin: skin)
                } label: {
                    RemoteImage(url: skin.imageURL, contentPadding: 28)
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                        .cardSurface(cornerRadius: 20)
                }
                .buttonStyle(.plain)
                .padding(.horizontal, 20)
                .tag(index)
            }
        }
        .tabViewStyle(.page(indexDisplayMode: .never))
        .frame(height: 280)
    }
}
