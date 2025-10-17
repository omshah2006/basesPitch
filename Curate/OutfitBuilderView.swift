//
//  OutfitBuilderView.swift
//  Curate
//
//  Created by Om Shah on 10/17/25.
//

import SwiftUI

struct OutfitBuilderView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var outfits: [Outfit] = OutfitStore.load()
    @State private var closetItems: [ClothingItem] = []
    @State private var selectedIds: Set<UUID> = []
    @State private var name: String = ""

    let onCreate: (Outfit) -> Void

    var body: some View {
        NavigationStack {
            List(closetItems, selection: $selectedIds) { item in
                VStack(alignment: .leading, spacing: 2) {
                    Text(item.name)
                    Text("\(item.category) • \(item.color)")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
            }
            .navigationTitle("New Outfit")
            .environment(\.editMode, .constant(.active))
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .principal) {
                    TextField("Outfit name", text: $name)
                        .textFieldStyle(.roundedBorder)
                        .frame(maxWidth: 200)
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        let outfit = Outfit(name: name.isEmpty ? defaultOutfitName() : name, itemIds: Array(selectedIds))
                        outfits.insert(outfit, at: 0)
                        OutfitStore.save(outfits)
                        onCreate(outfit)
                        dismiss()
                    }
                    .disabled(selectedIds.isEmpty)
                }
            }
            .onAppear(perform: loadCloset)
        }
    }

    private func defaultOutfitName() -> String {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        return formatter.string(from: Date())
    }

    private func loadCloset() {
        if let data = UserDefaults.standard.data(forKey: "closetItems"),
           let decoded = try? JSONDecoder().decode([ClothingItem].self, from: data) {
            closetItems = decoded
        }
    }
}

#Preview {
    OutfitBuilderView { _ in }
}


