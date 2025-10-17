//
//  ContentView.swift
//  Curate
//
//  Created by Om Shah on 10/17/25.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            HomeView()
                .tabItem {
                    Label("Home", systemImage: "house")
                }

            ClosetView()
                .tabItem {
                    Label("Closet", systemImage: "hanger")
                }

            CalendarView()
                .tabItem {
                    Label("Plan", systemImage: "calendar")
                }

            ProfileView()
                .tabItem {
                    Label("Profile", systemImage: "person")
                }
        }
    }
}

#Preview {
    ContentView()
}
