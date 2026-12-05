//
//  Layout.swift
//  ReflectIT
//
//  Shared sizes so every screen lines up.
//

import SwiftUI

enum Layout {
    /// Space between the screen edge and the content.
    static let margin: CGFloat = 27
    static let cardRadius: CGFloat = 16
    /// Screens in one reflection: emotion, verse, quiet time, then four writing steps.
    static let totalSteps = 7
}

extension View {
    /// The soft cream card used for verse, song, prompts and notes.
    func infoCard() -> some View {
        self
            .padding(.horizontal, 24)
            .padding(.vertical, 20)
            .frame(maxWidth: .infinity, minHeight: 80, alignment: .leading)
            .background(
                RoundedRectangle(cornerRadius: Layout.cardRadius)
                    .fill(Color.tertiaryTextColor)
            )
    }
}
