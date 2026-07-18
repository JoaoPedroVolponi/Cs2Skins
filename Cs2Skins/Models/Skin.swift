import Foundation

struct Skin: Identifiable {
    let id: String
    let name: String
    let description: String
    let weaponID: String
    let weaponName: String
    let category: String
    let patternName: String
    let minFloat: Double?
    let maxFloat: Double?
    let rarityName: String
    let rarityColorHex: String
    let stattrak: Bool
    let exteriorName: String
    let collectionName: String
    let imageURL: URL
}

extension Skin {
    /// Nome sem o prefixo da arma (parte depois do "|") e sem a estrela.
    var shortName: String {
        let base = name.components(separatedBy: "|").last ?? name
        return base
            .replacingOccurrences(of: "★", with: "")
            .trimmingCharacters(in: .whitespaces)
    }

    /// A API não expõe o market_hash_name exato (que inclui o exterior),
    /// então o botão abre a busca do Market, que resolve para qualquer skin.
    var steamMarketURL: URL {
        let query = name
            .replacingOccurrences(of: "★", with: "")
            .trimmingCharacters(in: .whitespaces)
        var components = URLComponents(string: "https://steamcommunity.com/market/search")!
        components.queryItems = [
            URLQueryItem(name: "appid", value: "730"),
            URLQueryItem(name: "q", value: query),
        ]
        return components.url!
    }

    /// Preço fictício determinístico — a API do ByMykel não fornece preços.
    var displayPrice: String {
        var hash: UInt64 = 5381
        for byte in id.utf8 { hash = hash &* 33 &+ UInt64(byte) }
        let value = Double(hash % 250_000) / 100.0 + 5.0
        return "R$ " + String(format: "%.2f", value).replacingOccurrences(of: ".", with: ",")
    }
}
