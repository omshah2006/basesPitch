//
//  ShoppingSuggestionsView.swift
//  Curate
//
//  Created by Om Shah on 10/17/25.
//

import SwiftUI

struct ShoppingSuggestion: Identifiable {
    let id = UUID()
    let title: String
    let subtitle: String
    let price: String
    let icon: String
}

struct ShoppingSuggestionsView: View {
    private let suggestions: [ShoppingSuggestion] = [
        .init(title: "Clean White Tee", subtitle: "Slim Fit", price: "$18", icon: "tshirt"),
        .init(title: "Dark Denim Jeans", subtitle: "Straight", price: "$49", icon: "pants"),
        .init(title: "Minimal Sneakers", subtitle: "White", price: "$65", icon: "shoeprints.fill"),
        .init(title: "Lightweight Jacket", subtitle: "Windbreaker", price: "$79", icon: "cloud.wind")
    ]

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text("Shopping Suggestions")
                    .font(.title3)
                    .fontWeight(.semibold)
                Spacer()
            }

            ForEach(suggestions) { s in
                HStack(spacing: 12) {
                    ZStack {
                        Circle()
                            .fill(BrandTheme.primary.opacity(0.08))
                            .frame(width: 40, height: 40)
                        Image(systemName: s.icon)
                            .font(.system(size: 16, weight: .semibold))
                            .foregroundStyle(BrandTheme.primary)
                    }
                    VStack(alignment: .leading, spacing: 2) {
                        Text(s.title)
                            .font(.headline)
                        Text(s.subtitle)
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                    Spacer()
                    Text(s.price)
                        .fontWeight(.semibold)
                }
                .padding(12)
                .background(.quaternary.opacity(0.3))
                .cornerRadius(10)
            }
        }
        .cardStyle()
    }
}

#Preview {
    ShoppingSuggestionsView()
}


