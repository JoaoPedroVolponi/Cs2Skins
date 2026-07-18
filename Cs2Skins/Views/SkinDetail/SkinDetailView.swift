import SwiftUI

struct SkinDetailView: View {
    let skin: Skin

    private var floatRange: String? {
        guard let min = skin.minFloat, let max = skin.maxFloat else { return nil }
        return String(format: "%.2f – %.2f", min, max)
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                heroImage

                titleSection

                details

                if !skin.description.isEmpty {
                    Text(skin.description)
                        .font(.system(size: 14))
                        .foregroundColor(.appMuted)
                        .lineSpacing(5)
                }
            }
            .padding(.horizontal, 20)
            .padding(.top, 8)
            .padding(.bottom, 32)
        }
        .background(Color.appBackground.ignoresSafeArea())
        .navigationBarTitleDisplayMode(.inline)
    }

    private var heroImage: some View {
        RemoteImage(url: skin.imageURL, contentPadding: 28)
            .frame(maxWidth: .infinity)
            .frame(height: 220)
            .cardSurface(cornerRadius: 20)
    }

    private var titleSection: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text(skin.name)
                .font(.system(size: 24, weight: .bold))
                .foregroundColor(.white)

            RarityLabel(
                colorHex: skin.rarityColorHex,
                text: skin.rarityName,
                dotSize: 10,
                fontSize: 14
            )
        }
    }

    private var details: some View {
        VStack(spacing: 0) {
            if let floatRange {
                DetailRow(label: "Float", value: floatRange)
                divider
            }
            DetailRow(label: "Padrão", value: skin.patternName)
            divider
            DetailRow(label: "Coleção", value: skin.collectionName)
            divider
            DetailRow(label: "Categoria", value: skin.category)
            if skin.stattrak {
                divider
                DetailRow(label: "StatTrak™", value: "Disponível")
            }
        }
    }

    private var divider: some View {
        Divider().overlay(Color.appSurface2)
    }
}

#Preview {
    NavigationStack {
        SkinDetailView(skin: .preview)
    }
    .preferredColorScheme(.dark)
}
