//
//  Gender.swift
//  Attention_helper
//
//  Created by Hongyi Hao on 12/1/26.
//
import Foundation

/// A user's gender, as chosen on their profile.
enum Gender: String, Codable, CaseIterable, Identifiable {
    case male
    case female
    case nonBinary
    case preferNotToSay

    var id: Self { self }

    /// Text shown in the UI.
    var displayName: String {
        switch self {
        case .male: "Male"
        case .female: "Female"
        case .nonBinary: "Non-binary"
        case .preferNotToSay: "Prefer not to say"
        }
    }
}
