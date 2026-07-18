import SwiftUI

struct HomeView: View {
    @EnvironmentObject private var store: SkinsStore
    @State private var searchText = ""
    @State private var selectedCategory = SkinsStore.allCategory

    var body: some View {
        Group {
            switch store.state {
            case .loading:
                LoadingStateView(message: "Carregando skins…")
            case .failed:
                ErrorStateView(
                    title: "Não foi possível carregar as skins",
                    message: "Verifique sua conexão e tente novamente.",
                    actionTitle: "Tentar novamente",
                    action: store.retry
                )
            case .loaded:
                content
            }
        }
        .background(Color.appBackground.ignoresSafeArea())
        .toolbar(.hidden, for: .navigationBar)
        .task { await store.load() }
    }

    private var content: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                Text("CS2 Skins")
                    .font(.system(size: 28, weight: .bold))
                    .foregroundColor(.white)

                SearchField(text: $searchText, placeholder: "Buscar arma")

                CategoryFilterRow(categories: store.categories, selected: $selectedCategory)

                weaponResults
            }
            .padding(.horizontal, 20)
            .padding(.top, 12)
            .padding(.bottom, 32)
        }
    }

    private var weaponResults: some View {
        let weapons = store.weapons(category: selectedCategory, search: searchText)
        return Group {
            if weapons.isEmpty {
                Text("Nenhuma arma encontrada")
                    .font(.system(size: 14))
                    .foregroundColor(.appMuted)
                    .frame(maxWidth: .infinity)
                    .padding(.top, 60)
            } else {
                WeaponGrid(weapons: weapons)
            }
        }
    }
}

#Preview {
    NavigationStack {
        HomeView()
    }
    .environmentObject(SkinsStore())
    .preferredColorScheme(.dark)
}
