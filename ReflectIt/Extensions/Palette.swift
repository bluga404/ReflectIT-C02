//
//  Palette.swift
//  ReflectIT
//
//  Colors for the soft gradients and the faces (see DECISIONS.md, 16, 24).
//

import SwiftUI

extension Color {
    /// Makes a color from a hex number, for example `Color(hex: 0xF4C542)`.
    init(hex: UInt32) {
        self.init(
            red: Double((hex >> 16) & 0xFF) / 255,
            green: Double((hex >> 8) & 0xFF) / 255,
            blue: Double(hex & 0xFF) / 255
        )
    }

    // MARK: Face colors, one per feeling
    static let faceSenang = Color(hex: 0xF4C542)
    static let faceSedih = Color(hex: 0x8FB8DE)
    static let faceTakut = Color(hex: 0xB9A6E3)
    static let faceMarah = Color(hex: 0xF08A6C)
    /// Face before a feeling is picked.
    static let faceCalm = Color(hex: 0xB4C6D4)
    /// Resting face on the home screen.
    static let faceHome = Color(hex: 0x9FC3E0)

    // MARK: Neutral color for the home screen, the reminder sheet, and before a feeling is picked.
    // Warm gray: it is not close to any of the four feeling colors, so a pick always shows a clear change.
    static let tintNeutral = Color(hex: 0xDDD9D2)
}
