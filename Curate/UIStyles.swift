//
//  UIStyles.swift
//  Curate
//
//  Created by Om Shah on 10/17/25.
//

import SwiftUI

struct CardBackground: ViewModifier {
    func body(content: Content) -> some View {
        content
            .brandCardStyle()
    }
}

extension View {
    func cardStyle() -> some View { modifier(CardBackground()) }
}


