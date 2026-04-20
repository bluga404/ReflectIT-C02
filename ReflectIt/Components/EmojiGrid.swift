//
//  EmojiGrid.swift
//  ReflectIt
//
//  Created by Walker Valentinus Simanjuntak on 20/04/26.
//

import SwiftUI

// MARK: - EmojiGridCard
struct EmojiGridCard: View {

    // MARK: Input

    /// The emotion data to display.
    let item: EmojiItem

    /// Whether this card is currently selected.
    let isSelected: Bool

    /// Called when the user taps the card.
    let onTap: () -> Void

    // MARK: Body

    var body: some View {
        Button(action: onTap) {
            VStack(spacing: 8) {
                // Large emoji glyph.
                Text(item.emoji)
                    .font(.system(size: 45))

                // Emotion name.
                Text(item.emojiName)
                    .font(.subheadline)
                    .fontWeight(.medium)
                    .foregroundColor(.primary)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 20)
            // Background: subtle blue tint when selected, plain otherwise.
            .background(
                RoundedRectangle(cornerRadius: 16)
                    .fill(
                        isSelected
                            ? Color.primaryButtonAndText.opacity(0.08)
                            : Color(.systemBackground)
                    )
            )
            // Border: brand blue (2 pt) when selected, light gray (1 pt) otherwise.
            .overlay(
                RoundedRectangle(cornerRadius: 16)
                    .stroke(
                        isSelected
                            ? Color.primaryButtonAndText
                            : Color.gray.opacity(0.25),
                        lineWidth: isSelected ? 3 : 1
                    )
            )
        }
        // Suppress the default blue tint that Button applies on tap.
        .buttonStyle(.plain)
    }
}
