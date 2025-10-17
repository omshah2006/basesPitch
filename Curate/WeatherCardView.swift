//
//  WeatherCardView.swift
//  Curate
//
//  Created by Om Shah on 10/17/25.
//

import SwiftUI

struct WeatherCardView: View {
    let temperature: String
    let precipitation: String
    let wind: String

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Label("Today", systemImage: "cloud.sun.fill")
                    .font(.headline)
                Spacer()
                Text(temperature)
                    .font(.title2)
                    .fontWeight(.semibold)
            }

            HStack(spacing: 16) {
                HStack(spacing: 6) {
                    Image(systemName: "cloud.rain.fill")
                    Text(precipitation)
                }
                HStack(spacing: 6) {
                    Image(systemName: "wind")
                    Text(wind)
                }
            }
            .foregroundStyle(.secondary)
        }
        .cardStyle()
    }
}

#Preview {
    WeatherCardView(temperature: "72°F", precipitation: "10%", wind: "6 mph")
}


