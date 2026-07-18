import SwiftUI

struct RemoteImage: View {
    let url: URL
    var contentPadding: CGFloat = 0

    var body: some View {
        AsyncImage(url: url) { image in
            image
                .resizable()
                .scaledToFit()
                .padding(contentPadding)
        } placeholder: {
            ProgressView().tint(.appMuted)
        }
    }
}
