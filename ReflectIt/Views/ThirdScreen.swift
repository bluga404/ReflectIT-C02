//
//  ThirdScreen.swift
//  ReflectIt
//
//  Created by Walker Valentinus Simanjuntak on 11/04/26.
//

import SwiftUI

// MARK: - ThirdScreen

/// The "Bahan Refleksi" screen — the third step in the reflection flow.
///
/// Shows a centered header, a Bible verse card, and a worship song card,
/// then offers a "Mulai Refleksi" button that pushes ``ReflectionFlowView``
/// to begin the 5-step guided journal.
///
/// All content constants (verse, song, artist) live here and are forwarded
/// to ``ReflectionFlowView`` so they can be stored inside ``JournalItem``
/// when the user finishes the reflection.
struct ThirdScreen: View {

    // MARK: - Input

    /// The emotion selected on ``SecondScreen``. Forwarded to
    /// ``ReflectionFlowView`` so it is saved in ``JournalItem``.
    var selectedEmoji: EmojiItem?

    // MARK: - Content constants

    /// Bible verse reference displayed on the verse card and embedded
    /// in the Step 3 reflection prompt.
    let bibleVerse = "Mazmur 118:18"

    /// Full text of the verse, shown as the card subtitle.
    let bibleVerseContent =
        "Lebih baik berlindung pada TUHAN dari pada percaya kepada manusia."

    /// Title of the recommended worship song.
    let songTitle = "Pelangi Kasihmu"

    /// Artist / vocalist of the recommended worship song.
    let songArtist = "Nikita"

    // MARK: - Body

    var body: some View {
        VStack(spacing: 0) {

            // MARK: Header
            VStack(spacing: 8) {
                Text("Bahan Refleksi")
                    .font(.largeTitle.bold())
                    .multilineTextAlignment(.center)

                Text("Berdasarkan perasaanmu, ayat dan lagu\nini mungkin dapat membantu")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                    .fontDesign(.serif)
                    .multilineTextAlignment(.center)
            }
            .frame(maxWidth: .infinity)
            .padding(.horizontal, 20)
            .padding(.top, 8)
            .padding(.bottom, 28)

            // MARK: Verse card
            // Shows the verse reference as the large title and the full
            // verse text as the subtitle below it.
            ReflectionMaterialCard(
                title: bibleVerse, subtitle: bibleVerseContent, systemImage: "book.closed.fill"
            )
            .padding(.horizontal, 20)

            // MARK: Song card
            // Shows the song title as the large title and the artist below.
            ReflectionMaterialCard(
                title: songTitle, subtitle: songArtist, systemImage: "music.note"
            )
            .padding(.horizontal, 20)
            .padding(.top, 16)

            Spacer()

            // MARK: Start button
            // Pushes ReflectionFlowView, passing all context needed to build
            // and save the JournalItem at the end of the 5-step flow.
            NavigationLink {
                ReflectionFlowView(
                    selectedEmoji: selectedEmoji,
                    verse: bibleVerse,
                    song: songTitle
                )
            } label: {
                Text("Mulai Refleksi")
                    .font(.headline.bold())
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 16)
                    .background(Color.primaryButtonAndText.gradient)
                    .clipShape(Capsule())
            }
            .padding(.horizontal, 20)
            .padding(.bottom, 16)
        }
        // Hide the default navigation title; the custom "Bahan Refleksi"
        // heading inside the body takes its place.
        .navigationTitle("")
        .navigationBarTitleDisplayMode(.inline)
    }
}

// MARK: - ReflectionMaterialCard

/// A bordered card with a large primary title and a small secondary subtitle.
///
/// Used on ``ThirdScreen`` for both the verse card (reference + content)
/// and the song card (title + artist). The card uses the system background
/// colour so it adapts correctly to light and dark mode.
private struct ReflectionMaterialCard: View {

    /// The large primary text — verse reference or song title.
    let title: String

    /// The smaller secondary text — verse content or artist name.
    let subtitle: String

    /// The SF Symbol name shown to the left of the title.
    /// Use `"book.closed.fill"` for the verse card and `"music.note"` for the song card.
    let systemImage: String

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack(spacing: 8) {
                Image(systemName: systemImage)
                    .foregroundColor(.primaryButtonAndText)
                Text(title)
                    .font(.title.bold())
                    .foregroundColor(.primary)
                    .fontDesign(.serif)
            }

            Text(subtitle)
                .font(.subheadline)
                .foregroundColor(.primary)
                .fixedSize(horizontal: false, vertical: true)
                .italic()
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(20)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color(.systemBackground))
        )
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(Color.gray.opacity(0.25), lineWidth: 1)
        )
    }
}

#Preview {
    NavigationStack {
        ThirdScreen(selectedEmoji: EmojiItem.allEmojis.first)
            .environment(JournalStore())
    }
}
