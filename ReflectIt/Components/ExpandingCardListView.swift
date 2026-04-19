//
//  ExpandingCardListView.swift
//  ReflectIt
//
//  Created by Walker Valentinus Simanjuntak on 12/04/26.
//

import SwiftUI

// MARK: - ExpandingCardListView

/// Renders the full list of emotion cards and manages which one is expanded.
///
/// `ExpandingCardListView` acts as the coordinator between the parent screen
/// (``SecondScreen``) and each individual ``ExpandingCardView``.
///
/// ## How selection works
/// - The parent passes `selectedCardIndex` as a `@Binding`.
/// - When the user taps a card, this view updates the binding:
///   - If that card was already selected → sets index to `nil` (deselect).
///   - If a different card was tapped → sets index to the new position.
/// - Each ``ExpandingCardView`` receives `isExpanded: selectedCardIndex == index`,
///   so only the card whose index matches is ever shown in the expanded state.
/// - The change is wrapped in a spring animation for a natural feel.
///
/// ## Data source
/// The emoji list comes from ``EmojiItem/allEmojis`` — the shared static
/// array on the model. This keeps the component free of hardcoded data
/// and ensures ``SecondScreen`` and this view always agree on indices.
struct ExpandingCardListView: View {

    // MARK: - Binding

    /// The index (within `emojis`) of the currently expanded card,
    /// or `nil` if no card is selected.
    ///
    /// Written by this view (on tap), read by ``SecondScreen`` (to know
    /// which emotion was chosen) and by each ``ExpandingCardView``
    /// (to know whether it should render in the expanded state).
    @Binding var selectedCardIndex: Int?

    // MARK: - Data

    /// The list of all available emotions, sourced from the shared
    /// ``EmojiItem/allEmojis`` static array.
    ///
    /// Using the static property (rather than a local array) means there
    /// is exactly one canonical list in the app — the indices here are
    /// the same indices ``SecondScreen`` uses to look up `selectedEmoji`.
    let emojis = EmojiItem.allEmojis

    // MARK: - Body

    var body: some View {

        VStack(spacing: 20) {
            ForEach(emojis.indices, id: \.self) { index in

                ExpandingCardView(
                    item: emojis[index],
                    isExpanded: selectedCardIndex == index
                )
                .onTapGesture {
                    // Animate the expand/collapse transition with a spring
                    // that feels snappy but not jarring.
                    withAnimation(
                        .spring(response: 0.5, dampingFraction: 0.7, blendDuration: 0.5)
                    ) {
                        if selectedCardIndex == index {
                            // Tapping the already-selected card deselects it.
                            selectedCardIndex = nil
                        } else {
                            // Tapping a new card selects it (and implicitly
                            // collapses the previously expanded card, because
                            // only one index can equal selectedCardIndex).
                            selectedCardIndex = index
                        }
                    }
                }
                // The selected card gets less horizontal padding to create a
                // visual "pop-out" effect, emphasising the active selection.
                .padding(.horizontal, selectedCardIndex == index ? 10 : 20)
            }
        }
        .padding()
    }
}

#Preview {
    ExpandingCardListView(selectedCardIndex: .constant(nil))
}
