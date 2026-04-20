//
//  JournalHistoryCardView.swift
//  ReflectIt
//
//  Created by Walker Valentinus Simanjuntak on 26/04/26.
//

import SwiftUI

// MARK: - JournalHistoryCardView

/// A tappable history card displayed in the list on ``FirstScreen``.
///
/// ## Layout
/// ```
/// ┌──────────────────────────────────────────┐
/// │  Minggu, 19 April 2026             😊    │
/// │  Mazmur 118:18                            │
/// │  Engkau memberiku kesehatan hari ini...   │
/// └──────────────────────────────────────────┘
/// ```
/// - **Date** — large bold title, formatted with full day-of-week in Indonesian.
/// - **Verse reference** — shown in the brand blue colour beneath the date.
/// - **Sneak peek** — the first non-empty reflection text, capped at 2 lines.
/// - **Emotion emoji** — resolved from ``EmojiItem/allEmojis`` by matching the
///   stored emotion name; positioned in the top-trailing corner.
///
/// ## Tap behaviour
/// Opens ``JournalSummaryModalView`` as a sheet, where the user can read
/// and edit the full reflection.
struct JournalHistoryCardView: View {

    // MARK: - Input

    /// The journal entry to display.
    let item: JournalItem

    // MARK: - State

    /// Controls presentation of the editable detail sheet.
    @State private var showDetail = false

    // MARK: - Computed helpers

    /// Date formatted as "Minggu, 19 April 2026" using the Indonesian locale.
    private var formattedDate: String {
        let f = DateFormatter()
        f.locale = Locale(identifier: "id_ID")
        f.dateFormat = "EEEE, d MMMM yyyy"
        return f.string(from: item.date)
    }

    /// The emoji glyph that matches the stored emotion name.
    ///
    /// Looks up ``EmojiItem/allEmojis`` by `emojiName`. Falls back to "😶"
    /// if the emotion name no longer exists in the list.
    private var emotionEmoji: String {
        EmojiItem.allEmojis.first { $0.emojiName == item.emotion }?.emoji ?? "😶"
    }

    /// The first non-empty reflection text from the four journal fields.
    ///
    /// Shown as a 2-line preview beneath the verse reference so the user
    /// can identify the entry at a glance without opening it.
    private var sneakPeek: String {
        [item.thankfulText, item.reasonText, item.reminderText, item.actionText]
            .first { !$0.isEmpty } ?? ""
    }

    // MARK: - Body

    var body: some View {
        Button {
            showDetail = true
        } label: {
            HStack(alignment: .top, spacing: 12) {

                // Left column: date, verse, sneak peek.
                VStack(alignment: .leading, spacing: 6) {

                    // Date — large bold title.
                    Text(formattedDate)
                        .font(.title2.bold())
                        .foregroundColor(.primary)
                        .fixedSize(horizontal: false, vertical: true)

                    // Verse reference in brand colour.
                    Text(item.verse)
                        .font(.subheadline.weight(.medium))
                        .foregroundColor(.primaryButtonAndText)

                    // Sneak peek: first non-empty reflection text.
                    if !sneakPeek.isEmpty {
                        Text(sneakPeek)
                            .font(.caption)
                            .foregroundColor(.secondary)
                            .lineLimit(2)
                            .padding(.top, 2)
                    }
                }

                Spacer(minLength: 8)

                // Trailing emoji — visually identifies the emotion at a glance.
                Text(emotionEmoji)
                    .font(.system(size: 44))
            }
            .padding(16)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(
                RoundedRectangle(cornerRadius: 16)
                    .fill(Color(.systemBackground))
            )
            .overlay(
                RoundedRectangle(cornerRadius: 16)
                    .stroke(Color.gray.opacity(0.2), lineWidth: 1)
            )
        }
        .buttonStyle(.plain)
        // Opens the editable detail sheet.
        .sheet(isPresented: $showDetail) {
            JournalSummaryModalView(item: item)
        }
    }
}

// MARK: - Preview

#Preview {
    JournalHistoryCardView(
        item: JournalItem(
            emotion: "Senang",
            verse: "Mazmur 118:18",
            song: "Pelangi Kasihmu",
            thankfulText: "Engkau memberiku kesehatan hari ini.",
            reasonText: "Aku bertemu dengan teman lama.",
            reminderText: "Untuk selalu mengandalkan Tuhan.",
            actionText: "Berdoa setiap pagi."
        )
    )
    .padding()
    .environment(JournalStore())
}
