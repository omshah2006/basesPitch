//
//  CurateApp.swift
//  Curate
//
//  Created by Om Shah on 10/17/25.
//

import SwiftUI

@main
struct CurateApp: App {
    @AppStorage("appTheme") private var appTheme: String = "system" // system | light | dark
    var body: some Scene {
        WindowGroup {
            ContentView()
                .preferredColorScheme(colorScheme(from: appTheme))
                .tint(BrandTheme.primary)
        }
    }

    private func colorScheme(from value: String) -> ColorScheme? {
        switch value {
        case "light":
            return .light
        case "dark":
            return .dark
        default:
            return nil // follow system
        }
    }
}
