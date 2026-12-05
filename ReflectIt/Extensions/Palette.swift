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

    // MARK: Pale gradient colors, one per writing step
    static let tintTeduh = Color(hex: 0xD4E4F3)
    static let tintSyukur = Color(hex: 0xF5DDAA)
    static let tintRefleksi = Color(hex: 0xC9E8EB)
    static let tintPengakuan = Color(hex: 0xDDD3F2)
    static let tintHarapan = Color(hex: 0xC9ECD9)
}
