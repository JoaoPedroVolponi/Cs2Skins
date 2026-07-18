import Foundation

struct SkinsAPIClient {
    static let endpoint = URL(
        string: "https://raw.githubusercontent.com/ByMykel/CSGO-API/main/public/api/en/skins.json"
    )!

    /// Idade máxima do cache em disco antes de baixar de novo (24h).
    private let maxCacheAge: TimeInterval = 24 * 60 * 60

    private var cacheFileURL: URL {
        FileManager.default.urls(for: .cachesDirectory, in: .userDomainMask)[0]
            .appendingPathComponent("skins-api-cache.json")
    }

    func fetchSkins() async throws -> [Skin] {
        if let cached = freshCacheData(), let skins = try? decode(cached) {
            return skins
        }

        do {
            let (data, response) = try await URLSession.shared.data(from: Self.endpoint)
            if let http = response as? HTTPURLResponse, !(200...299).contains(http.statusCode) {
                throw URLError(.badServerResponse)
            }
            let skins = try decode(data)
            try? data.write(to: cacheFileURL, options: .atomic)
            return skins
        } catch {
            // Sem rede: cai para o cache mesmo vencido, se existir.
            if let stale = try? Data(contentsOf: cacheFileURL), let skins = try? decode(stale) {
                return skins
            }
            throw error
        }
    }

    private func freshCacheData() -> Data? {
        guard
            let attributes = try? FileManager.default.attributesOfItem(atPath: cacheFileURL.path),
            let modified = attributes[.modificationDate] as? Date,
            Date().timeIntervalSince(modified) < maxCacheAge
        else { return nil }
        return try? Data(contentsOf: cacheFileURL)
    }

    private func decode(_ data: Data) throws -> [Skin] {
        try JSONDecoder().decode([APISkin].self, from: data).compactMap { $0.toSkin() }
    }
}
