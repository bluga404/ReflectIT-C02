//
//  JournalHistoryCardView.swift
//  ReflectIt
//
//  Created by Walker Valentinus Simanjuntak on 26/04/26.
//

import SwiftUI

// MARK: - JournalHistoryCardView

/// A compact, tappable card that summarises a single past reflection entry.
///
/// Displayed in the scrollable list on ``FirstScreen``, one card per
/// ``JournalItem`` in ``JournalStore/journals`` (newest first).
///
/// ## Layout
/// The card uses a horizontal layout:
/// - A narrow **blue accent bar** on the left communicates the app's brand.
/// - A **vertical stack** in the centre shows the date, emotion name,
///   and verse reference (truncated to one line if too long).
/// - A **chevron** on the right signals that the card is tappable.
///
/// ## Tap behaviour
/// Tapping anywhere on the card sets `showSummary` to `true`, which
/// presents ``JournalSummaryModalView`` as a sheet. The modal is
/// read-only — the user can review their reflection but cannot edit it.
struct JournalHistoryCardView: View {

    // MARK: - Input

    /// The journal entry to display on this card.
    let item: JournalItem

    // MARK: - State

    /// Controls whether the read-only summary sheet is presented.
    @State private var showSummary = false

    // MARK: - Helpers

    /// The entry date formatted for Indonesian locale at medium length
    /// (e.g. "19 Apr 2026").
    private var formattedDate: String {
        let f = DateFormatter()
        f.locale = Locale(identifier: "id_ID")
        f.dateStyle = .medium
        return f.string(from: item.date)
    }

    // MARK: - Body

    var body: some View {
        Button {
            showSummary = true
        } label: {
            HStack(spacing: 16) {

                // Left brand accent bar.
                RoundedRectangle(cornerRadius: 3)
                    .fill(Color.primaryButtonAndText)
                    .frame(width: 4)

                // Card content: date → emotion → verse.
                VStack(alignment: .leading, spacing: 4) {
                    Text(formattedDate)
                        .font(.caption)
                        .foregroundColor(.secondary)

                    Text(item.emotion)
                        .font(.headline)
                        .foregroundColor(.primary)

                    Text(item.verse)
                        .font(.caption)
                        .foregroundColor(.secondary)
                        .lineLimit(1)  // Prevents long verse titles from wrapping.
                }

                Spacer()

                // Disclosure indicator.
                Image(systemName: "chevron.right")
                    .font(.caption.weight(.semibold))
                    .foregroundColor(.secondary)
            }
            .padding(16)
            .background(
                RoundedRectangle(cornerRadius: 14)
                    .fill(Color(.secondarySystemBackground))  // Adapts to light/dark mode.
            )
        }
        .buttonStyle(.plain)  // Prevents the default blue tint on tap.
        // Present the full read-only summary when the card is tapped.
        .sheet(isPresented: $showSummary) {
            JournalSummaryModalView(item: item)
        }
    }
}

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
}
