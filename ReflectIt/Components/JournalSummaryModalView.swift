//
//  JournalSummaryModalView.swift
//  ReflectIt
//
//  Created by Walker Valentinus Simanjuntak on 26/04/26.
//

import SwiftUI

// MARK: - JournalSummaryModalView

/// An editable detail sheet for a single past reflection entry.
///
/// Presented by ``JournalHistoryCardView`` when the user taps a history card.
///
/// ## Layout sections
/// 1. **Meta row** — emotion pill + full date.
/// 2. **Verse** — reference displayed as a non-editable info row.
/// 3. **Song** — title displayed as a non-editable info row.
/// 4. **Reflection fields** — four editable `TextField`s for the four
///    journal steps (Ucapan Syukur, Refleksi Diri, Pengakuan Diri, Harapan).
///
/// ## Save flow
/// Tapping ✓ in the toolbar calls `save()`, which finds the item in
/// ``JournalStore`` by `id` and updates its four mutable text fields in place.
///
/// ## Discard flow
/// Tapping ✕ when nothing has changed dismisses immediately.
/// If any field was edited, a confirmation alert asks whether to discard.
struct JournalSummaryModalView: View {

    // MARK: - Input

    /// The journal entry to display and potentially edit.
    let item: JournalItem

    // MARK: - Environment

    /// Used to persist edits back to the shared store.
    @Environment(JournalStore.self) private var journalStore

    @Environment(\.dismiss) private var dismiss

    // MARK: - Local editable state
    //
    // Initialised from `item` so the fields pre-fill with the saved text.
    // On save these values replace the corresponding fields in the store.

    /// Editable copy of the Ucapan Syukur answer.
    @State private var thankfulText: String
    /// Editable copy of the Refleksi Diri answer.
    @State private var reasonText: String
    /// Editable copy of the Pengakuan Diri answer.
    @State private var reminderText: String
    /// Editable copy of the Harapan answer.
    @State private var actionText: String

    // MARK: - Alert state

    /// Controls visibility of the unsaved-changes confirmation alert.
    @State private var showDiscardAlert = false

    // MARK: - Init

    /// Seeds the editable `@State` fields from the stored ``JournalItem``.
    init(item: JournalItem) {
        self.item = item
        _thankfulText = State(initialValue: item.thankfulText)
        _reasonText = State(initialValue: item.reasonText)
        _reminderText = State(initialValue: item.reminderText)
        _actionText = State(initialValue: item.actionText)
    }

    // MARK: - Helpers

    /// Full Indonesian date, e.g. "Minggu, 19 April 2026".
    private var formattedDate: String {
        let f = DateFormatter()
        f.locale = Locale(identifier: "id_ID")
        f.dateFormat = "EEEE, d MMMM yyyy"
        return f.string(from: item.date)
    }

    /// Emoji glyph for the stored emotion name.
    private var emotionEmoji: String {
        EmojiItem.allEmojis.first { $0.emojiName == item.emotion }?.emoji ?? "😶"
    }

    /// `true` when any text field differs from the originally saved value.
    private var hasChanges: Bool {
        thankfulText != item.thankfulText || reasonText != item.reasonText
            || reminderText != item.reminderText || actionText != item.actionText
    }

    // MARK: - Body

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {

                    // MARK: Meta row — emotion pill + date
                    HStack(spacing: 12) {
                        // Emotion displayed as a tinted capsule with its emoji.
                        HStack(spacing: 6) {
                            Text(emotionEmoji)
                                .font(.body)
                            Text(item.emotion)
                                .font(.subheadline.weight(.semibold))
                        }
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

                    // MARK: Verse (read-only)
                    VStack(alignment: .leading, spacing: 4) {
                        Label("Firman Tuhan", systemImage: "book.closed.fill")
                            .font(.caption.weight(.semibold))
                            .foregroundColor(.secondary)
                        Text(item.verse)
                            .font(.body.weight(.semibold))
                    }

                    // MARK: Song (read-only)
                    VStack(alignment: .leading, spacing: 4) {
                        Label("Lagu", systemImage: "music.note")
                            .font(.caption.weight(.semibold))
                            .foregroundColor(.secondary)
                        Text(item.song)
                            .font(.body.weight(.semibold))
                    }

                    Divider()

                    // MARK: Editable reflection fields
                    // Each section shows its step name as a caption label
                    // above a multi-line text field.

                    EditableSection(
                        title: "Ucapan Syukur",
                        placeholder: "Aku ingin berterima kasih kepada-Mu karena...",
                        text: $thankfulText
                    )

                    EditableSection(
                        title: "Refleksi Diri",
                        placeholder: "Hari ini aku merasa...",
                        text: $reasonText
                    )

                    EditableSection(
                        title: "Pengakuan Diri",
                        placeholder: "Aku merasa terlalu cepat puas/senang/sedih...",
                        text: $reminderText
                    )

                    EditableSection(
                        title: "Harapan",
                        placeholder: "Aku menyerahkan rasa cemas ini...",
                        text: $actionText
                    )
                }
                .padding(20)
            }
            .navigationTitle("Detail Refleksi")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {

                // MARK: Discard button (✕)
                // Dismisses immediately if nothing changed; shows an alert
                // asking for confirmation when there are unsaved edits.
                ToolbarItem(placement: .topBarLeading) {
                    Button {
                        if hasChanges {
                            showDiscardAlert = true
                        } else {
                            dismiss()
                        }
                    } label: {
                        Image(systemName: "xmark")
                            .fontWeight(.bold)
                            .foregroundColor(.red)
                    }
                }

                // MARK: Save button (✓)
                // Writes the edited text back to JournalStore and closes.
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        save()
                    } label: {
                        Image(systemName: "checkmark")
                            .fontWeight(.bold)
                            .foregroundColor(.primaryButtonAndText)
                    }
                }
            }
            // Unsaved-changes confirmation alert.
            .alert("Buang Perubahan?", isPresented: $showDiscardAlert) {
                Button("Buang", role: .destructive) { dismiss() }
                Button("Batal", role: .cancel) {}
            } message: {
                Text("Perubahan yang kamu buat belum disimpan.")
            }
        }
    }

    // MARK: - Actions

    /// Finds the entry in ``JournalStore`` by `id` and overwrites its four
    /// text fields with the locally edited values, then dismisses the sheet.
    private func save() {
        guard let index = journalStore.journals.firstIndex(where: { $0.id == item.id })
        else {
            dismiss()
            return
        }

        journalStore.journals[index].thankfulText = thankfulText
        journalStore.journals[index].reasonText = reasonText
        journalStore.journals[index].reminderText = reminderText
        journalStore.journals[index].actionText = actionText
        dismiss()
    }
}

// MARK: - EditableSection

/// A labelled, multi-line editable text field used inside ``JournalSummaryModalView``.
///
/// The label sits above the field as a small bold caption. An empty field
/// shows a placeholder in secondary colour. Text grows vertically as the
/// user types, between 3 and 6 lines.
private struct EditableSection: View {

    /// The step name shown as the section label (e.g. "Ucapan Syukur").
    let title: String

    /// Placeholder text shown when the field is empty.
    let placeholder: String

    /// Two-way binding to the editable text.
    @Binding var text: String

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.caption.weight(.semibold))
                .foregroundColor(.secondary)

            TextField(placeholder, text: $text, axis: .vertical)
                .lineLimit(3...6)
                .padding(12)
                .background(
                    RoundedRectangle(cornerRadius: 10)
                        .fill(Color(.secondarySystemBackground))
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 10)
                        .stroke(Color.secondaryButtonAndText.opacity(0.4), lineWidth: 1)
                )
        }
    }
}

// MARK: - Preview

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
    .environment(JournalStore())
}
