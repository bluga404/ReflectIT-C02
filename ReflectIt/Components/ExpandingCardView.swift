//
//  ExpandingCardView.swift
//  ReflectIt
//
//  Created by Walker Valentinus Simanjuntak on 11/04/26.
//

import SwiftUI

// MARK: - ExpandingCardView

/// A single emotion card that can be collapsed (showing only the name)
/// or expanded (showing the emoji glyph and a guiding description).
///
/// `ExpandingCardView` is stateless — it simply renders the correct layout
/// based on the `isExpanded` flag it receives. All tap handling and state
/// management are owned by the parent ``ExpandingCardListView``, which
/// passes a binding down and orchestrates the expand/collapse animation.
///
/// ## Layout
/// - **Collapsed** — fixed 77 pt height, semi-transparent background,
///   shows only `item.emojiName`.
/// - **Expanded** — fixed 178 pt height, full-opacity branded background,
///   shows `item.emojiName`, `item.emoji`, and `item.description`.
///   The extra content fades in with a combined opacity + slide transition.
struct ExpandingCardView: View {

    // MARK: - Input

    /// The emotion data to display on this card.
    var item: EmojiItem

    /// Whether this card is currently selected and should show its full content.
    ///
    /// Toggled by ``ExpandingCardListView`` when the user taps this card.
    /// Driving layout from a parent-owned bool (rather than local `@State`)
    /// guarantees that only one card can be expanded at a time.
    var isExpanded: Bool
    @Environment(\.colorScheme) var colorScheme

    // MARK: - Body

    var body: some View {

        // MARK: Card Container
        VStack(alignment: .leading, spacing: 10) {

            // Always-visible emotion name.
            Text(item.emojiName)
                .font(.system(size: 34, weight: .bold))
                .padding(.horizontal)
                .foregroundColor(.white)

            // Expanded-only content: emoji glyph and description.
            // The transition combines a fade with an upward slide so the
            // content appears to emerge from inside the card.
            if isExpanded {
                Text(item.emoji)
                    .font(.system(size: 34))
                    .padding([.horizontal])

                Text(item.description)
                    .font(.system(size: 15))
                    .padding([.horizontal, .bottom])
                    .foregroundColor(.white)
                    .transition(.opacity.combined(with: .move(edge: .bottom)))
            }
        }
        .frame(maxWidth: .infinity)
        // Height animates between the two states when isExpanded changes.
        .frame(height: isExpanded ? 178 : 77)
        // Full opacity when expanded (selected), half-opacity when collapsed.
        .background(Color(isExpanded ? .primaryButtonAndText : item.color.opacity(colorScheme == .dark ? 0.5 : 0.8)))
        .cornerRadius(20)
        // Subtle drop shadow using the card's accent color.
        .shadow(
            color: item.color.opacity(0.4),
            radius: 10,
            x: 0,
            y: 5
        )
    }
}
