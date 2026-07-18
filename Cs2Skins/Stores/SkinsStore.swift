import Combine
import SwiftUI

@MainActor
final class SkinsStore: ObservableObject {
    enum LoadState {
        case loading
        case loaded
        case failed
    }

    static let allCategory = "Todas"

    @Published private(set) var state: LoadState = .loading
    @Published private(set) var skins: [Skin] = []
    @Published private(set) var weapons: [Weapon] = []
    @Published private(set) var categories: [String] = []
    @Published private(set) var favoriteSkinIDs: Set<String> = []

    private var weaponCategories: [String: String] = [:]
    private let client = SkinsAPIClient()

    // MARK: - Carregamento

    func load() async {
        guard skins.isEmpty else { return }
        state = .loading
        do {
            apply(try await client.fetchSkins())
            state = .loaded
        } catch {
            state = .failed
        }
    }

    func retry() {
        Task { await load() }
    }

    // MARK: - Consultas

    func skins(for weapon: Weapon) -> [Skin] {
        skins.filter { $0.weaponID == weapon.id }
    }

    func weapons(category: String, search: String) -> [Weapon] {
        weapons.filter { weapon in
            let matchesCategory = category == Self.allCategory
                || weaponCategories[weapon.id] == category
            let matchesSearch = search.isEmpty
                || weapon.name.localizedCaseInsensitiveContains(search)
            return matchesCategory && matchesSearch
        }
    }

    // MARK: - Favoritos

    func isFavorite(_ skin: Skin) -> Bool {
        favoriteSkinIDs.contains(skin.id)
    }

    func toggleFavorite(_ skin: Skin) {
        if favoriteSkinIDs.contains(skin.id) {
            favoriteSkinIDs.remove(skin.id)
        } else {
            favoriteSkinIDs.insert(skin.id)
        }
    }

    // MARK: - Montagem do catálogo

    private func apply(_ skins: [Skin]) {
        self.skins = skins

        var order: [String] = []
        var grouped: [String: [Skin]] = [:]
        for skin in skins {
            if grouped[skin.weaponID] == nil { order.append(skin.weaponID) }
            grouped[skin.weaponID, default: []].append(skin)
        }

        weapons = order.compactMap { id in
            guard let group = grouped[id], let first = group.first else { return nil }
            return Weapon(id: id, name: first.weaponName, imageURL: first.imageURL, skinCount: group.count)
        }
        weaponCategories = grouped.compactMapValues { $0.first?.category }

        let preferredOrder = ["Pistols", "Rifles", "SMGs", "Heavy", "Knives", "Gloves", "Equipment"]
        let present = Set(skins.map(\.category))
        let extras = present.subtracting(preferredOrder).sorted()
        categories = [Self.allCategory] + preferredOrder.filter(present.contains) + extras
    }
}
