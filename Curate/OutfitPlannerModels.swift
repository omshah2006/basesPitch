//
//  OutfitPlannerModels.swift
//  Curate
//
//  Created by Om Shah on 10/17/25.
//

import Foundation

struct PlannedOutfit: Identifiable, Codable, Equatable {
    let id: UUID
    var outfitId: UUID
    var date: Date // normalized to midnight for grouping

    init(id: UUID = UUID(), outfitId: UUID, date: Date) {
        self.id = id
        self.outfitId = outfitId
        self.date = PlannedOutfit.normalize(date)
    }

    static func normalize(_ date: Date) -> Date {
        Calendar.current.startOfDay(for: date)
    }
}

enum PlanStore {
    private static let key = "plannedOutfits"

    static func load() -> [PlannedOutfit] {
        guard let data = UserDefaults.standard.data(forKey: key) else { return [] }
        return (try? JSONDecoder().decode([PlannedOutfit].self, from: data)) ?? []
    }

    static func save(_ plans: [PlannedOutfit]) {
        if let data = try? JSONEncoder().encode(plans) {
            UserDefaults.standard.set(data, forKey: key)
        }
    }
}


