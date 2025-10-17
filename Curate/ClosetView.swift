//
//  ClosetView.swift
//  Curate
//
//  Created by Om Shah on 10/17/25.
//

import SwiftUI
import PhotosUI

struct ClothingItem: Identifiable, Codable, Equatable {
    let id: UUID
    var name: String
    var category: String
    var color: String

    init(id: UUID = UUID(), name: String, category: String, color: String) {
        self.id = id
        self.name = name
        self.category = category
        self.color = color
    }
}

struct ClosetView: View {
    @State private var items: [ClothingItem] = []
    @State private var isPresentingAdd: Bool = false
    @State private var isPresentingBuilder: Bool = false
    @State private var selectedPhotos: [PhotosPickerItem] = []
    @State private var userImages: [UIImage] = []

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    // Photo upload section
                    VStack(spacing: 16) {
                        Text("Your Style")
                            .font(.title2)
                            .fontWeight(.semibold)

                        if userImages.isEmpty {
                            VStack(spacing: 12) {
                                Image(systemName: "camera.fill")
                                    .font(.system(size: 48))
                                    .foregroundStyle(BrandTheme.primary)
                                Text("Upload photos to get started")
                                    .font(.headline)
                                Text("Add photos of yourself to help AI curate outfits")
                                    .font(.subheadline)
                                    .foregroundStyle(.secondary)
                                    .multilineTextAlignment(.center)
                            }
                            .padding(32)
                            .background(
                                RoundedRectangle(cornerRadius: 16)
                                    .fill(BrandTheme.primary.opacity(0.05))
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 16)
                                            .stroke(BrandTheme.primary.opacity(0.2), style: StrokeStyle(lineWidth: 2, dash: [8]))
                                    )
                            )
                        } else {
                            LazyVGrid(columns: [GridItem(.adaptive(minimum: 120), spacing: 12)], spacing: 12) {
                                ForEach(Array(userImages.enumerated()), id: \.offset) { _, img in
                                    Image(uiImage: img)
                                        .resizable()
                                        .scaledToFill()
                                        .frame(width: 120, height: 120)
                                        .clipped()
                                        .cornerRadius(12)
                                }
                            }
                        }

                        PhotosPicker(selection: $selectedPhotos, maxSelectionCount: 10, matching: .images) {
                            Label(userImages.isEmpty ? "Upload Photos" : "Add More Photos", systemImage: "square.and.arrow.up")
                        }
                        .buttonStyle(.borderedProminent)
                    }
                    .cardStyle()

                    // Clothing items section
                    if !items.isEmpty {
                        VStack(alignment: .leading, spacing: 12) {
                            Text("Clothing Items")
                                .font(.title3)
                                .fontWeight(.semibold)

                            ForEach(items) { item in
                                HStack {
                                    VStack(alignment: .leading, spacing: 4) {
                                        Text(item.name)
                                            .font(.headline)
                                        HStack(spacing: 8) {
                                            Text(item.category)
                                            Text("•")
                                            Text(item.color)
                                        }
                                        .foregroundStyle(.secondary)
                                        .font(.subheadline)
                                    }
                                    Spacer()
                                }
                                .padding(12)
                                .background(.quaternary.opacity(0.3))
                                .cornerRadius(8)
                            }
                        }
                        .cardStyle()
                    }
                }
                .padding()
                
                // Shopping suggestions inline inside scroll
                ShoppingSuggestionsView()
                    .padding(.horizontal)
                    .padding(.bottom)
            }
            .navigationTitle("Closet")
            .toolbar {
                ToolbarItem(placement: .primaryAction) {
                    Button {
                        isPresentingAdd = true
                    } label: {
                        Image(systemName: "plus")
                    }
                    .accessibilityLabel("Add item")
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        isPresentingBuilder = true
                    } label: {
                        Label("New Outfit", systemImage: "square.stack.3d.up")
                    }
                }
            }
            .sheet(isPresented: $isPresentingAdd) {
                AddClothingItemView { newItem in
                    items.append(newItem)
                    save()
                }
            }
            .sheet(isPresented: $isPresentingBuilder) {
                OutfitBuilderView { _ in }
            }
        }
        .onAppear(perform: load)
        .task(id: selectedPhotos) {
            await loadSelectedPhotos()
        }
    }

    private func delete(at offsets: IndexSet) {
        items.remove(atOffsets: offsets)
        save()
    }

    private func load() {
        if let data = UserDefaults.standard.data(forKey: "closetItems"),
           let decoded = try? JSONDecoder().decode([ClothingItem].self, from: data) {
            items = decoded
        }
        if let imageDatas = UserDefaults.standard.array(forKey: "userImages") as? [Data] {
            userImages = imageDatas.compactMap { UIImage(data: $0) }
        }
    }

    private func save() {
        if let data = try? JSONEncoder().encode(items) {
            UserDefaults.standard.set(data, forKey: "closetItems")
        }
    }

    private func loadSelectedPhotos() async {
        var newImages: [UIImage] = []
        for item in selectedPhotos {
            if let data = try? await item.loadTransferable(type: Data.self),
               let image = UIImage(data: data) {
                newImages.append(image)
            }
        }
        if !newImages.isEmpty {
            userImages.append(contentsOf: newImages)
            let datas = userImages.compactMap { $0.jpegData(compressionQuality: 0.85) }
            UserDefaults.standard.set(datas, forKey: "userImages")
        }
    }
}

private struct AddClothingItemView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var name: String = ""
    @State private var category: String = "Top"
    @State private var color: String = "Black"

    var onAdd: (ClothingItem) -> Void

    var body: some View {
        NavigationStack {
            Form {
                Section(header: Text("Details")) {
                    TextField("Name", text: $name)
                    Picker("Category", selection: $category) {
                        Text("Top").tag("Top")
                        Text("Bottom").tag("Bottom")
                        Text("Shoes").tag("Shoes")
                        Text("Outerwear").tag("Outerwear")
                        Text("Accessory").tag("Accessory")
                    }
                    TextField("Color", text: $color)
                }
            }
            .navigationTitle("Add Item")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Add") {
                        let newItem = ClothingItem(name: name.trimmingCharacters(in: .whitespaces), category: category, color: color.trimmingCharacters(in: .whitespaces))
                        onAdd(newItem)
                        dismiss()
                    }
                    .disabled(name.trimmingCharacters(in: .whitespaces).isEmpty)
                }
            }
        }
    }
}

#Preview {
    ClosetView()
}


