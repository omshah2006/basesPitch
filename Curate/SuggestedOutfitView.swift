//
//  SuggestedOutfitView.swift
//  Curate
//
//  Created by Om Shah on 10/17/25.
//

import SwiftUI

struct SuggestedOutfitView: View {
    let temperature: String
    let precipitation: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Image(systemName: "sparkles")
                    .foregroundStyle(BrandTheme.primary)
                Text("Today's Suggestion")
                    .font(.headline)
                    .fontWeight(.semibold)
                Spacer()
            }
            
            VStack(alignment: .leading, spacing: 8) {
                Text("Based on the weather, try:")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                
                HStack(spacing: 12) {
                    suggestionChip("White Tee", icon: "tshirt")
                    suggestionChip("Dark Jeans", icon: "pants")
                    suggestionChip("Sneakers", icon: "shoeprints.fill")
                }
            }
            
            if precipitation.contains("10") || precipitation.contains("20") {
                HStack(spacing: 8) {
                    Image(systemName: "cloud.rain.fill")
                        .foregroundStyle(.blue)
                    Text("Consider bringing a light jacket")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
            }
        }
        .cardStyle()
    }
    
    private func suggestionChip(_ text: String, icon: String) -> some View {
        HStack(spacing: 6) {
            Image(systemName: icon)
                .font(.system(size: 12, weight: .medium))
            Text(text)
                .font(.system(size: 12, weight: .medium))
        }
        .padding(.horizontal, 10)
        .padding(.vertical, 6)
        .background(BrandTheme.primary.opacity(0.1))
        .clipShape(Capsule())
    }
}

#Preview {
    SuggestedOutfitView(temperature: "72°F", precipitation: "10%")
}
