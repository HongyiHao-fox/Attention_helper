//
//  profile.swift
//  Attention_helper
//
//  Created by Hongyi Hao on 12/1/26.
//
import SwiftUI

// MARK: - Model

/// The data a user fills in. Codable so it can be saved as JSON.
struct Profile: Codable {
    var name: String = ""
    var email: String = ""
    var birthday: Date = Calendar.current.date(byAdding: .year, value: -20, to: .now) ?? .now
    var dailyFocusMinutes: Int = 60
    var bio: String = ""
}

// MARK: - View

struct ProfileView: View {
    /// Saved profile, persisted across app launches (UserDefaults under the hood).
    @AppStorage("userProfile") private var storedProfile: Data = Data()

    /// The profile being edited on screen.
    @State private var profile = Profile()
    @State private var showSaved = false

    /// Name is required; email is optional but must look like an email if filled in.
    private var isValid: Bool {
        let nameOK = !profile.name.trimmingCharacters(in: .whitespaces).isEmpty
        let emailOK = profile.email.isEmpty || profile.email.contains("@")
        return nameOK && emailOK
    }

    var body: some View {
        NavigationStack {
            Form {
                Section("Basic info") {
                    TextField("Name", text: $profile.name)
                        .textContentType(.name)

                    TextField("Email", text: $profile.email)
                        .textContentType(.emailAddress)
                        .keyboardType(.emailAddress)
                        .textInputAutocapitalization(.never)
                        .autocorrectionDisabled()

                    DatePicker("Birthday",
                               selection: $profile.birthday,
                               displayedComponents: .date)
                }

                Section("Focus goal") {
                    Stepper("\(profile.dailyFocusMinutes) min per day",
                            value: $profile.dailyFocusMinutes,
                            in: 15...480,
                            step: 15)
                }

                Section("About me") {
                    TextField("A short bio", text: $profile.bio, axis: .vertical)
                        .lineLimit(3...6)
                }
            }
            .navigationTitle("Your Profile")
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save", action: save)
                        .disabled(!isValid)
                }
            }
            .alert("Profile saved", isPresented: $showSaved) {
                Button("OK", role: .cancel) {}
            }
            .onAppear(perform: load)
        }
    }

    // MARK: - Persistence

    private func load() {
        if let saved = try? JSONDecoder().decode(Profile.self, from: storedProfile) {
            profile = saved
        }
    }

    private func save() {
        if let data = try? JSONEncoder().encode(profile) {
            storedProfile = data
        }
        showSaved = true
    }
}

#Preview {
    ProfileView()
}
