import Foundation

struct APISkin: Decodable {
    struct Named: Decodable {
        let id: String?
        let name: String?
    }

    struct Rarity: Decodable {
        let name: String?
        let color: String?
    }

    let id: String
    let name: String
    let description: String?
    let weapon: Named?
    let category: Named?
    let pattern: Named?
    let minFloat: Double?
    let maxFloat: Double?
    let rarity: Rarity?
    let stattrak: Bool?
    let wears: [Named]?
    let collections: [Named]?
    let crates: [Named]?
    let image: String?

    enum CodingKeys: String, CodingKey {
        case id, name, description, weapon, category, pattern
        case rarity, stattrak, wears, collections, crates, image
        case minFloat = "min_float"
        case maxFloat = "max_float"
    }
}

extension APISkin {
    
    func toSkin() -> Skin? {
        guard
            let weaponID = weapon?.id,
            let weaponName = weapon?.name,
            let imageString = image,
            let imageURL = URL(string: imageString)
        else { return nil }

        return Skin(
            id: id,
            name: name,
            description: cleanedDescription,
            weaponID: weaponID,
            weaponName: weaponName,
            category: category?.name ?? "Outros",
            patternName: pattern?.name ?? "Vanilla",
            minFloat: minFloat,
            maxFloat: maxFloat,
            rarityName: rarity?.name ?? "—",
            rarityColorHex: rarity?.color ?? "#8A939E",
            stattrak: stattrak ?? false,
            exteriorName: wears?.first?.name ?? "Vanilla",
            collectionName: collections?.first?.name ?? crates?.first?.name ?? "—",
            imageURL: imageURL
        )
    }

    private var cleanedDescription: String {
        (description ?? "")
            .replacingOccurrences(of: "\\n", with: "\n")
            .replacingOccurrences(of: "<[^>]+>", with: "", options: .regularExpression)
            .trimmingCharacters(in: .whitespacesAndNewlines)
    }
}
