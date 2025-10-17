//
//  CalendarView.swift
//  Curate
//
//  Created by Om Shah on 10/17/25.
//

import SwiftUI
import UIKit

struct CalendarView: View {
    @State private var selectedDate: Date = Date()
    @State private var outfits: [Outfit] = OutfitStore.load()
    @State private var closetItems: [ClothingItem] = []
    @State private var plans: [PlannedOutfit] = PlanStore.load()
    @State private var plannedDates: Set<DateComponents> = []

    var body: some View {
        NavigationStack {
            VStack(spacing: 12) {
                UICalendarRepresentable(selectedDate: $selectedDate, plannedDates: $plannedDates)

                List {
                    Section(header: Text(titleForSelectedDate())) {
                        let todaysPlans = plans.filter { PlannedOutfit.normalize($0.date) == PlannedOutfit.normalize(selectedDate) }
                        if todaysPlans.isEmpty {
                            Text("No outfits planned")
                                .foregroundStyle(.secondary)
                        } else {
                            ForEach(todaysPlans) { plan in
                                if let outfit = outfits.first(where: { $0.id == plan.outfitId }) {
                                    VStack(alignment: .leading, spacing: 4) {
                                        Text(outfit.name)
                                            .font(.headline)
                                        Text(resolveItems(outfit).map { $0.name }.joined(separator: ", "))
                                            .font(.subheadline)
                                            .foregroundStyle(.secondary)
                                    }
                                }
                            }
                        }
                    }
                }
                .listStyle(.insetGrouped)
            }
            .padding(.vertical)
            .navigationTitle("Planner")
            .onAppear(perform: reloadData)
        }
    }

    private func reloadData() {
        outfits = OutfitStore.load()
        plans = PlanStore.load()
        if let data = UserDefaults.standard.data(forKey: "closetItems"),
           let decoded = try? JSONDecoder().decode([ClothingItem].self, from: data) {
            closetItems = decoded
        } else {
            closetItems = []
        }
        
        // Update planned dates for calendar decorations
        plannedDates = Set(plans.map { Calendar.current.dateComponents([.year, .month, .day], from: $0.date) })
    }

    private func resolveItems(_ outfit: Outfit) -> [ClothingItem] {
        let idSet = Set(outfit.itemIds)
        return closetItems.filter { idSet.contains($0.id) }
    }

    private func titleForSelectedDate() -> String {
        let f = DateFormatter()
        f.dateStyle = .full
        return f.string(from: selectedDate)
    }
}

private struct UICalendarRepresentable: UIViewRepresentable {
    @Binding var selectedDate: Date
    @Binding var plannedDates: Set<DateComponents>

    func makeUIView(context: Context) -> UICalendarView {
        let calendarView = UICalendarView()
        calendarView.calendar = Calendar.current
        calendarView.availableDateRange = DateInterval(start: Date(timeIntervalSince1970: 0), end: Date.distantFuture)
        calendarView.fontDesign = .rounded
        calendarView.selectionBehavior = UICalendarSelectionSingleDate(delegate: context.coordinator)
        
        return calendarView
    }

    func updateUIView(_ uiView: UICalendarView, context: Context) {
        // Update the coordinator with new planned dates
        context.coordinator.updatePlannedDates(plannedDates)
    }

    func makeCoordinator() -> Coordinator { 
        Coordinator(self, plannedDates: plannedDates) 
    }

    final class Coordinator: NSObject, UICalendarSelectionSingleDateDelegate {
        let parent: UICalendarRepresentable
        private var plannedDates: Set<DateComponents>
        
        init(_ parent: UICalendarRepresentable, plannedDates: Set<DateComponents>) { 
            self.parent = parent
            self.plannedDates = plannedDates
        }
        
        func updatePlannedDates(_ newDates: Set<DateComponents>) {
            self.plannedDates = newDates
        }

        func dateSelection(_ selection: UICalendarSelectionSingleDate, didSelectDate dateComponents: DateComponents?) {
            guard let dc = dateComponents, let date = dc.date else { return }
            parent.selectedDate = date
        }
    }
}

#Preview {
    CalendarView()
}


