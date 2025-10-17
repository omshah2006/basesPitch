//
//  OutfitCardView.swift
//  Curate
//
//  Created by Om Shah on 10/17/25.
//

import SwiftUI

struct OutfitCardView: View {
    let outfit: Outfit
    let items: [ClothingItem]
    @State private var isPresentingPlanSheet: Bool = false
    @State private var selectedDate: Date = Date()

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack {
                Text(outfit.name)
                    .font(.title3)
                    .fontWeight(.semibold)
                Spacer()
                Image(systemName: "square.stack.3d.up")
                    .foregroundStyle(.secondary)
            }

            if !items.isEmpty {
                let columns = [GridItem(.adaptive(minimum: 140), spacing: 10)]
                LazyVGrid(columns: columns, alignment: .leading, spacing: 10) {
                    ForEach(items) { item in
                        HStack(spacing: 8) {
                            Image(systemName: icon(for: item.category))
                                .font(.system(size: 14, weight: .medium))
                            Text(item.name)
                                .font(.system(size: 14, weight: .medium))
                                .lineLimit(1)
                                .truncationMode(.tail)
                        }
                        .padding(.horizontal, 14)
                        .padding(.vertical, 10)
                        .background(BrandTheme.primary.opacity(0.08))
                        .clipShape(Capsule())
                        .frame(maxWidth: .infinity, alignment: .leading)
                    }
                }
            } else {
                Text("No items found")
                    .foregroundStyle(.secondary)
                    .font(.subheadline)
            }

            HStack {
                Spacer()
                Button {
                    isPresentingPlanSheet = true
                } label: {
                    Label("Add to Plan", systemImage: "calendar.badge.plus")
                }
                .buttonStyle(.borderedProminent)
            }
        }
        .cardStyle()
        .frame(maxWidth: .infinity, alignment: .leading)
        .sheet(isPresented: $isPresentingPlanSheet) {
            NavigationStack {
                Form {
                    DatePicker("Date", selection: $selectedDate, displayedComponents: .date)
                }
                .navigationTitle("Schedule Outfit")
                .toolbar {
                    ToolbarItem(placement: .cancellationAction) {
                        Button("Cancel") { isPresentingPlanSheet = false }
                    }
                    ToolbarItem(placement: .confirmationAction) {
                        Button("Add") {
                            var plans = PlanStore.load()
                            let plan = PlannedOutfit(outfitId: outfit.id, date: selectedDate)
                            plans.append(plan)
                            PlanStore.save(plans)
                            isPresentingPlanSheet = false
                        }
                    }
                }
            }
        }
    }

    private func icon(for category: String) -> String {
        switch category.lowercased() {
        case "top": return "tshirt"
        case "bottom": return "pants"
        case "shoes": return "shoeprints.fill"
        case "outerwear": return "cloud.drizzle" // placeholder icon
        case "accessory": return "scissors"
        default: return "tag"
        }
    }
}

#Preview {
    OutfitCardView(outfit: Outfit(name: "Casual Friday", itemIds: []), items: [])
}


