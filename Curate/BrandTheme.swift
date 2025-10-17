//
//  BrandTheme.swift
//  Curate
//
//  Created by Om Shah on 10/17/25.
//

import SwiftUI

enum BrandTheme {
    static let primary = Color(red: 0.18, green: 0.43, blue: 0.96) // modern blue
    static let secondary = Color(red: 0.98, green: 0.46, blue: 0.35) // coral accent
    static let subtleFill = Color.primary.opacity(0.06)
}

struct BrandCardBackground: ViewModifier {
    func body(content: Content) -> some View {
        content
            .padding(16)
            .background(
                RoundedRectangle(cornerRadius: 14, style: .continuous)
                    .fill(
                        LinearGradient(
                            colors: [BrandTheme.subtleFill, .clear],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .overlay(
                        RoundedRectangle(cornerRadius: 14, style: .continuous)
                            .stroke(.separator.opacity(0.9), lineWidth: 1)
                    )
            )
    }
}

extension View {
    func brandCardStyle() -> some View { modifier(BrandCardBackground()) }
}


