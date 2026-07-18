import SwiftUI

struct CategoryFilterRow: View {
    let categories: [String]
    @Binding var selected: String

    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 10) {
                ForEach(categories, id: \.self) { category in
                    Button {
                        selected = category
                    } label: {
                        CategoryChip(title: category, isSelected: selected == category)
                    }
                    .buttonStyle(.plain)
                }
            }
        }
    }
}
