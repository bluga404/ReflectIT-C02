//
//  SecondScreen.swift
//  ReflectIt
//
//  Created by Walker Valentinus Simanjuntak on 12/04/26.
//

import SwiftUI

// MARK: - SecondScreen

/// The emotion-selection screen — the second step in the reflection flow.
///
/// `SecondScreen` presents a vertically scrollable list of emotion cards
/// via ``ExpandingCardListView``. The user taps a card to expand it and
/// reveal its emoji and description; tapping it again collapses it.
/// Only one card can be expanded (and therefore selected) at a time.
///
/// ## Selection → data flow
/// `selectedCardIndex` stores the index of the tapped card within
/// ``EmojiItem/allEmojis``. An `.onChange` observer converts that index
/// into a full ``EmojiItem`` value stored in `selectedEmoji`.
/// `selectedEmoji` is then forwarded to ``ThirdScreen`` when the user
/// taps "Selanjutnya".
///
/// ## Navigation
/// `SecondScreen` does **not** own a `NavigationStack`. It inherits the
/// one from ``FirstScreen``, so the back button and title bar are managed
/// by the parent stack. This also means ``ThirdScreen``'s `dismissToRoot`
/// action can pop all the way back to ``FirstScreen`` in one step.
struct SecondScreen: View {

    // MARK: - State

    /// The index (within ``EmojiItem/allEmojis``) of the currently selected
    /// emotion card, or `nil` if nothing has been selected yet.
    ///
    /// Passed as a `@Binding` to ``ExpandingCardListView`` so the child
    /// component can both read the current selection and update it on tap.
    /// The "Selanjutnya" button remains disabled while this is `nil`.
    @State private var selectedCardIndex: Int? = nil

    /// The full ``EmojiItem`` resolved from `selectedCardIndex`.
    ///
    /// Updated automatically by the `.onChange` modifier whenever
    /// `selectedCardIndex` changes. Passed to ``ThirdScreen`` so it can
    /// display the emotion name in the journaling prompt and save it
    /// inside ``JournalItem``.
    @State private var selectedEmoji: EmojiItem? = nil

    // MARK: - Body

    var body: some View {

        ScrollView {
            VStack(alignment: .center, spacing: 20) {

                // MARK: Emotion Card List
                // Renders all available emotion cards. The binding allows
                // ExpandingCardListView to update selectedCardIndex when
                // the user taps a card.
                VStack {
                    ExpandingCardListView(selectedCardIndex: $selectedCardIndex)
                }

                // MARK: Next Button
                // Navigates to ThirdScreen, passing the resolved EmojiItem.
                // Disabled and shown in gray until the user selects an emotion.
                HStack {
                    NavigationLink {
                        ThirdScreen(selectedEmoji: selectedEmoji)
                    } label: {
                        Text("Selanjutnya")
                            .foregroundColor(.white)
                            .font(.title2.bold())
                            .frame(width: 300, height: 40)
                            .background(
                                // Gray when nothing is selected, brand blue otherwise.
                                selectedCardIndex == nil
                                    ? Color.gray : Color.primaryButtonAndText
                            )
                            .clipShape(RoundedRectangle(cornerRadius: 30))
                            .shadow(radius: 1)
                    }
                    .disabled(selectedCardIndex == nil)
                }
            }
            .padding()
        }
        .navigationTitle("Halo,")
        .navigationSubtitle("Bagaimana perasaanmu saat ini?")
        .navigationBarTitleDisplayMode(.large)
        // MARK: Selection observer
        // Whenever selectedCardIndex changes, resolve it to the matching
        // EmojiItem from the shared allEmojis array. If the user deselects
        // (tapping the same card again), selectedEmoji is cleared to nil.
        .onChange(of: selectedCardIndex) { _, newIndex in
            if let index = newIndex {
                selectedEmoji = EmojiItem.allEmojis[index]
            } else {
                selectedEmoji = nil
            }
        }
    }
}

#Preview {
    SecondScreen()
}
