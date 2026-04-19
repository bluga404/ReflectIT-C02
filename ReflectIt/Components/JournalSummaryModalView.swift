//
//  JournalSummaryModalView.swift
//  ReflectIt
//
//  Created by Walker Valentinus Simanjuntak on 26/04/26.
//

import SwiftUI

// MARK: - JournalSummaryModalView

/// A read-only sheet that displays the complete summary of a past reflection.
///
/// Presented by ``JournalHistoryCardView`` when the user taps a history
/// card on ``FirstScreen``. The user can scroll through all the details
/// of that reflection session but cannot edit any of the content.
///
/// ## Layout sections
/// 1. **Meta row** — emotion pill (tinted capsule) + formatted date.
/// 2. **Verse & song** — the Bible verse and worship song from that session.
/// 3. **Reflection answers** — the four written responses, each rendered
///    by the private ``SummarySection`` helper. Empty fields show "—".
struct JournalSummaryModalView: View {

    // MARK: - Input

    /// The journal entry whose details are displayed in this sheet.
    let item: JournalItem

    // MARK: - Environment

    @Environment(\.dismiss) private var dismiss

    // MARK: - Helpers

    /// The entry date formatted for Indonesian locale at long length
    /// (e.g. "19 April 2026").
    private var formattedDate: String {
        let f = DateFormatter()
        f.locale = Locale(identifier: "id_ID")
        f.dateStyle = .long
        return f.string(from: item.date)
    }

    // MARK: - Body

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {

                    // MARK: Meta row
                    // Emotion displayed as a tinted capsule label on the left;
                    // long-form date floated to the trailing edge.
                    HStack(spacing: 12) {
                        Label(item.emotion, systemImage: "face.smiling")
                            .font(.subheadline.weight(.semibold))
                            .foregroundColor(.primaryButtonAndText)
                            .padding(.horizontal, 12)
                            .padding(.vertical, 6)
                            .background(Color.primaryButtonAndText.opacity(0.1))
                            .clipShape(Capsule())

                        Spacer()

                        Text(formattedDate)
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }

                    Divider()

                    // MARK: Verse
                    VStack(alignment: .leading, spacing: 8) {
                        Label("Firman Tuhan", systemImage: "book.closed.fill")
                            .font(.caption.weight(.semibold))
                            .foregroundColor(.secondary)
                        Text(item.verse)
                            .font(.body.weight(.semibold))
                    }

                    // MARK: Song
                    VStack(alignment: .leading, spacing: 8) {
                        Label("Lagu", systemImage: "music.note")
                            .font(.caption.weight(.semibold))
                            .foregroundColor(.secondary)
                        Text(item.song)
                            .font(.body.weight(.semibold))
                    }

                    Divider()

                    // MARK: Reflection answers
                    // Each SummarySection renders a label + the user's written
                    // response. An empty response is shown as "—" in secondary
                    // color to make it clear the field was not filled in.
                    SummarySection(
                        title: "Aku bersyukur karena...",
                        content: item.thankfulText
                    )
                    SummarySection(
                        title: "Aku merasa \(item.emotion) karena...",
                        content: item.reasonText
                    )
                    SummarySection(
                        title: "Melalui \(item.verse), aku diingatkan untuk...",
                        content: item.reminderText
                    )
                    SummarySection(
                        title: "Aku akan melakukan...",
                        content: item.actionText
                    )
                }
                .padding(20)
            }
            .navigationTitle("Ringkasan Refleksi")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        dismiss()
                    } label: {
                        Image(systemName: "xmark.circle.fill")
                            .symbolRenderingMode(.hierarchical)
                            .foregroundColor(.secondary)
                            .font(.title3)
                    }
                }
            }
        }
    }
}

// MARK: - SummarySection

/// A reusable read-only label + content pair used inside ``JournalSummaryModalView``.
///
/// - If `content` is non-empty, it is displayed in the primary text color.
/// - If `content` is empty (the user left the field blank), a dash "—" is
///   shown in the secondary color to indicate no answer was provided.
private struct SummarySection: View {

    /// The section heading (e.g. "Aku bersyukur karena...").
    let title: String

    /// The user's written response. May be empty.
    let content: String

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title)
                .font(.caption.weight(.semibold))
                .foregroundColor(.secondary)

            Text(content.isEmpty ? "—" : content)
                .font(.body)
                .foregroundColor(content.isEmpty ? .secondary : .primary)
                .fixedSize(horizontal: false, vertical: true)
        }
    }
}

#Preview {
    JournalSummaryModalView(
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
}
