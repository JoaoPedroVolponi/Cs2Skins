import SwiftUI

struct SearchField: View {
    @Binding var text: String
    var placeholder = "Buscar"

    var body: some View {
        HStack(spacing: 10) {
            Image(systemName: "magnifyingglass")
                .font(.system(size: 15))
                .foregroundColor(.appMuted)

            TextField("", text: $text, prompt: Text(placeholder).foregroundColor(.appMuted))
                .font(.system(size: 16))
                .foregroundColor(.white)
                .autocorrectionDisabled()
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 14)
        .background(Color.appSurface)
        .clipShape(Capsule())
    }
}
