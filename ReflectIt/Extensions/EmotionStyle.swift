//
//  EmotionStyle.swift
//  ReflectIT
//
//  How each feeling looks: the face color and the face.
//

import SwiftUI

extension EmotionType {
    var faceColor: Color {
        switch self {
        case .senang: return .faceSenang
        case .sedih: return .faceSedih
        case .takut: return .faceTakut
        case .marah: return .faceMarah
        }
    }

    var faceExpression: FaceExpression {
        switch self {
        case .senang: return .happy
        case .sedih: return .sad
        case .takut: return .scared
        case .marah: return .mad
        }
    }

    /// Pale color for the top of a screen. Always fades to the cream background.
    var gradientTint: Color { faceColor.opacity(0.45) }

    /// Words under the big face on the feeling screen.
    var sentence: String {
        switch self {
        case .senang: return "Aku merasa senang."
        case .sedih: return "Aku merasa sedih."
        case .takut: return "Aku merasa takut."
        case .marah: return "Aku merasa marah."
        }
    }
}

extension JournalClass {
    /// Pale color at the top of every screen in the reflection.
    /// It is the color of the feeling picked on the first screen (DECISIONS.md, 16).
    var screenTint: Color {
        selectedEmotion?.type.gradientTint ?? Color.faceCalm.opacity(0.45)
    }

    /// Strong color of the picked feeling, for small accents.
    var accentColor: Color {
        selectedEmotion?.type.faceColor ?? .faceHome
    }
}
