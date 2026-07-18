import Foundation

extension Skin {
    static let preview = Skin(
        id: "skin-e757fd7191f9",
        name: "★ Hand Wraps | Spruce DDPAT",
        description: "",
        weaponID: "leather_handwraps",
        weaponName: "Hand Wraps",
        category: "Gloves",
        patternName: "Spruce DDPAT",
        minFloat: 0.06,
        maxFloat: 0.8,
        rarityName: "Extraordinary",
        rarityColorHex: "#eb4b4b",
        stattrak: false,
        exteriorName: "Factory New",
        collectionName: "Glove Case",
        imageURL: URL(string: "https://community.akamai.steamstatic.com/economy/image/i0CoZ81Ui0m-9KwlBY1L_18myuGuq1wfhWSaZgMttyVfPaERSR0Wqmu7LAocGIGz3UqlXOLrxM-vMGmW8VNxu4vx603vRA_Olpfu-TVJ7uK9V6xsLvSEHGaA_u13ve5WSDu2jCIrujqNjsH_InuUaQQmDJd2Fu4NshO7kIGyYeu24Affg98UxCX_iXhJ5i465bwHT-N7rXbV3WG0")!
    )
}

extension Weapon {
    static let preview = Weapon(
        id: "leather_handwraps",
        name: "Hand Wraps",
        imageURL: Skin.preview.imageURL,
        skinCount: 14
    )
}
