//
//  HomeView.swift
//  Curate
//
//  Created by Om Shah on 10/17/25.
//

import SwiftUI

struct HomeView: View {
    // Hardcoded demo weather values
    private let demoTemperature: String = "72°F"
    private let demoPrecipitation: String = "10%"
    private let demoWind: String = "6 mph"
    private static let titleFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.locale = .current
        formatter.dateFormat = "LLLL d" // e.g., October 16
        return formatter
    }()

    private var todayTitle: String {
        Self.titleFormatter.string(from: Date())
    }

    @State private var outfits: [Outfit] = []
    @State private var closetItems: [ClothingItem] = []

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 16) {
                    Text("Curate today's outfit")
                        .foregroundStyle(.secondary)

                    WeatherCardView(
                        temperature: demoTemperature,
                        precipitation: demoPrecipitation,
                        wind: demoWind
                    )
                    
                    SuggestedOutfitView(
                        temperature: demoTemperature,
                        precipitation: demoPrecipitation
                    )
                    
                    ChatView()


                    if !outfits.isEmpty {
                        VStack(alignment: .leading, spacing: 8) {
//                            Text("Outfits")
//                                .font(.title3)
//                                .fontWeight(.semibold)
//                                .padding(.horizontal, 2)

                            VStack(spacing: 12) {
                                ForEach(outfits) { outfit in
                                    OutfitCardView(
                                        outfit: outfit,
                                        items: resolveItems(outfit)
                                    )
                                }
                            }
                        }
                    }
                }
                .padding()
            }
            .navigationTitle(todayTitle)
            .onAppear(perform: loadOutfits)
        }
    }

    private func loadOutfits() {
        outfits = OutfitStore.load()
        if let data = UserDefaults.standard.data(forKey: "closetItems"),
           let decoded = try? JSONDecoder().decode([ClothingItem].self, from: data) {
            closetItems = decoded
        } else {
            closetItems = []
        }
    }

    private func resolveItems(_ outfit: Outfit) -> [ClothingItem] {
        let idSet = Set(outfit.itemIds)
        return closetItems.filter { idSet.contains($0.id) }
    }
}

#Preview {
    HomeView()
}


