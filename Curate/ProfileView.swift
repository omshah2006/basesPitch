//
//  ProfileView.swift
//  Curate
//
//  Created by Om Shah on 10/17/25.
//

import SwiftUI

struct ProfileView: View {
    @AppStorage("appTheme") private var appTheme: String = "system"
    @AppStorage("userName") private var userName: String = "Om Shah"
    @AppStorage("userEmail") private var userEmail: String = "om@example.com"

    var body: some View {
        NavigationStack {
            Form {
                Section(header: Text("Account")) {
                    HStack(spacing: 12) {
                        Image(systemName: "person.circle.fill")
                            .font(.system(size: 44))
                            .foregroundStyle(.tint)
                        VStack(alignment: .leading, spacing: 8) {
                            TextField("Name", text: $userName)
                                .textContentType(.name)
                                .autocorrectionDisabled()
                                .textInputAutocapitalization(.words)
                                .font(.headline)
                            TextField("Email", text: $userEmail)
                                .textContentType(.emailAddress)
                                .keyboardType(.emailAddress)
                                .autocorrectionDisabled()
                                .textInputAutocapitalization(.never)
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                        }
                    }
                }

                Section(header: Text("Preferences")) {
                    Toggle("Notifications", isOn: .constant(true))
                    Picker("Appearance", selection: $appTheme) {
                        Text("System").tag("system")
                        Text("Light").tag("light")
                        Text("Dark").tag("dark")
                    }
                }

                Section {
                    Button(role: .destructive) {
                        // sign out
                    } label: {
                        Text("Sign Out")
                    }
                }
            }
            .navigationTitle("Profile")
        }
    }
}

#Preview {
    ProfileView()
}


