//
//  OutfitModels.swift
//  Curate
//
//  Created by Om Shah on 10/17/25.
//

import Foundation

struct Outfit: Identifiable, Codable, Equatable {
    let id: UUID
    var name: String
    var itemIds: [UUID]
    var createdAt: Date

    init(id: UUID = UUID(), name: String, itemIds: [UUID], createdAt: Date = Date()) {
        self.id = id
        self.name = name
        self.itemIds = itemIds
        self.createdAt = createdAt
    }
}

enum OutfitStore {
    private static let key = "outfits"

    static func load() -> [Outfit] {
        guard let data = UserDefaults.standard.data(forKey: key) else { return [] }
        return (try? JSONDecoder().decode([Outfit].self, from: data)) ?? []
    }

    static func save(_ outfits: [Outfit]) {
        if let data = try? JSONEncoder().encode(outfits) {
            UserDefaults.standard.set(data, forKey: key)
        }
    }
}


