//
//  SecondScreen.swift
//  ReflectIt
//
//  Created by Walker Valentinus Simanjuntak on 12/04/26.
//

import SwiftUI

// MARK: - SecondScreen
struct SecondScreen: View {

    // MARK: - State
    @State private var selectedEmoji: EmojiItem? = nil

    // MARK: - Data
    private let emojis = EmojiItem.allEmojis

    // MARK: - Computed helpers
    private var emojiPairs: [(EmojiItem, EmojiItem)] {
        var pairs: [(EmojiItem, EmojiItem)] = []
        var i = 0
        while i + 1 < emojis.count {
            pairs.append((emojis[i], emojis[i + 1]))
            i += 2
        }
        return pairs
    }
    
    private var lastEmojiIfOdd: EmojiItem? {
        emojis.count % 2 == 1 ? emojis.last : nil
    }

    // MARK: - Body

    var body: some View {
        VStack(spacing: 0) {

            // MARK: Header
            VStack(spacing: 8) {
                Text("Gimana Perasaanmu?")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .multilineTextAlignment(.center)
                    .frame(maxWidth: .infinity, alignment: .center)

                Text("Pilih emoji yang sesuai dengan kondisimu")
                    .font(.subheadline)
                    .fontDesign(.serif)
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
                    .frame(maxWidth: .infinity, alignment: .center)
            }
            .padding(.horizontal, 20)
            .padding(.top, 8)
            .padding(.bottom, 24)

            // MARK: Emoji Grid
            VStack(spacing: 16) {

                // Full two-card rows.
                ForEach(0..<emojiPairs.count, id: \.self) { i in
                    HStack(spacing: 16) {
                        EmojiGridCard(
                            item: emojiPairs[i].0,
                            isSelected: selectedEmoji?.id == emojiPairs[i].0.id
                        ) {
                            selectedEmoji = emojiPairs[i].0
                        }
                        .frame(maxWidth: .infinity)

                        EmojiGridCard(
                            item: emojiPairs[i].1,
                            isSelected: selectedEmoji?.id == emojiPairs[i].1.id
                        ) {
                            selectedEmoji = emojiPairs[i].1
                        }
                        .frame(maxWidth: .infinity)
                    }
                }

                if let last = lastEmojiIfOdd {
                    EmojiGridCard(
                        item: last,
                        isSelected: selectedEmoji?.id == last.id
                    ) {
                        selectedEmoji = last
                    }
                    .containerRelativeFrame(.horizontal) { width, _ in
                        (width - 56) / 2
                    }
                }
            }
            .padding(.horizontal, 20)
            .padding(.bottom, 12)

            // MARK: Save Button
            // Full-width capsule button. Disabled (gray) until a card is selected.
            NavigationLink {
                ThirdScreen(selectedEmoji: selectedEmoji)
            } label: {
                Text("Selanjutnya")
                    .font(.headline)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 16)
                    .background(
                        // Visually disabled when no emotion has been chosen.
                        selectedEmoji == nil
                        ? Color.gray.opacity(0.4).gradient
                        : Color.primaryButtonAndText.gradient
                    )
                    .clipShape(Capsule())
            }
            .disabled(selectedEmoji == nil)
            .padding(.horizontal, 20)
            .padding(.top, 12)
            .padding(.bottom, 16)
        }
        // Hide the default navigation title bar; the custom header above
        // takes its place.
        .navigationTitle("")
        .navigationBarTitleDisplayMode(.inline)
    }
}

// MARK: - Preview

#Preview {
    NavigationStack {
        SecondScreen()
    }
}
