//
//  JournalingModalView.swift
//  ReflectIt
//
//  Created by Walker Valentinus Simanjuntak on 14/04/26.
//

import SwiftUI

// MARK: - JournalingModalView

/// A sheet that guides the user through a five-paragraph guided prayer
/// and reflection, then saves the result as a ``JournalItem``.
///
/// The modal is presented by ``ThirdScreen`` when the user taps the
/// "Jurnal Refleksi" card. It combines static devotional paragraphs with
/// four editable `TextField`s whose values are owned by `ThirdScreen`
/// (passed as `@Binding`). This design keeps the parent responsible for
/// state lifetime — if the user closes and reopens the modal without
/// saving, the text they typed is preserved.
///
/// ## Save flow
/// 1. User taps the ✓ toolbar button.
/// 2. A ``JournalItem`` is constructed from the current field values.
/// 3. The `onSave` closure passes the item back to ``ThirdScreen``,
///    which appends it to ``JournalStore``.
/// 4. The modal dismisses itself.
///
/// ## Discard flow
/// 1. User taps the ✕ toolbar button.
/// 2. If any field has content, an alert asks for confirmation.
/// 3. If confirmed (or all fields were empty), the modal dismisses without saving.
struct JournalingModalView: View {

    // MARK: - Alert state

    /// Controls the visibility of the discard-confirmation alert.
    @State private var showAlert: Bool = false

    // MARK: - Context (injected by ThirdScreen)

    /// The name of the emotion the user selected (e.g. "Senang").
    ///
    /// Embedded in the third paragraph: *"Today I feel [emotion] because …"*
    /// and stored in the resulting ``JournalItem``.
    let emotion: String

    /// The Bible verse reference for this session (e.g. "Mazmur 118:18").
    ///
    /// Embedded in the fourth paragraph: *"Through [verse], I am reminded to …"*
    /// and stored in the resulting ``JournalItem``.
    let verse: String

    /// The worship song title for this session (e.g. "Pelangi Kasihmu").
    ///
    /// Stored in the resulting ``JournalItem`` for display in the summary.
    let song: String

    // MARK: - Environment

    @Environment(\.dismiss) private var dismiss

    // MARK: - Bindings (owned by ThirdScreen)

    /// The user's answer to *"I want to thank You because today You have …"*
    @Binding var thankfulText: String

    /// The user's answer to *"Today I feel [emotion] because …"*
    @Binding var reasonText: String

    /// The user's answer to *"Through [verse], I am reminded to …"*
    @Binding var reminderText: String

    /// The user's answer to *"I will keep my heart steadfast by doing …"*
    @Binding var actionText: String

    // MARK: - Callback

    /// Called with the completed ``JournalItem`` when the user taps ✓.
    ///
    /// ``ThirdScreen`` implements this closure to append the item to
    /// ``JournalStore`` and reset the text fields.
    var onSave: (JournalItem) -> Void

    // MARK: - Body

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {

                    // MARK: Paragraph 1 — Opening prayer (static)
                    // A fixed devotional sentence to centre the user's
                    // heart before they begin writing.
                    Group {
                        Text(
                            "Tuhan, saat ini aku mengambil waktu sejenak untuk hadir di hadapan-Mu dan menyadari penyertaan-Mu."
                        )
                        .font(.body)
                        .foregroundColor(.primary)
                    }

                    // MARK: Paragraph 2 — Gratitude prompt
                    // The user writes what they are thankful for today.
                    Group {
                        Text(
                            "Aku ingin berterima kasih kepada-Mu karena hari ini Engkau telah ..."
                        )
                        .font(.body)
                        .foregroundColor(.primary)

                        TextField("aku bersyukur karena...", text: $thankfulText, axis: .vertical)
                            .lineLimit(3...6)
                            .padding(12)
                            .background(Color(.secondarySystemBackground))
                            .clipShape(RoundedRectangle(cornerRadius: 10))
                            .overlay(
                                RoundedRectangle(cornerRadius: 10)
                                    .stroke(Color.secondaryButtonAndText.opacity(0.4), lineWidth: 1)
                            )
                    }

                    Divider()

                    // MARK: Paragraph 3 — Emotion reason prompt
                    // The emotion name is injected dynamically from the
                    // card the user selected on SecondScreen.
                    Group {
                        Text("Hari ini aku merasa **\(emotion)**, karena ...")
                            .font(.body)
                            .foregroundColor(.primary)

                        TextField(
                            "aku merasa demikian karena...", text: $reasonText, axis: .vertical
                        )
                        .lineLimit(3...6)
                        .padding(12)
                        .background(Color(.secondarySystemBackground))
                        .clipShape(RoundedRectangle(cornerRadius: 10))
                        .overlay(
                            RoundedRectangle(cornerRadius: 10)
                                .stroke(Color.secondaryButtonAndText.opacity(0.4), lineWidth: 1)
                        )
                    }

                    Divider()

                    // MARK: Paragraph 4 — Verse reminder prompt
                    // The verse reference is injected from ThirdScreen's
                    // bibleVerse constant.
                    Text("Melalui **\(verse)**, aku diingatkan untuk ...")
                        .font(.body)
                        .foregroundColor(.primary)

                    TextField("aku diingatkan untuk...", text: $reminderText, axis: .vertical)
                        .lineLimit(3...6)
                        .padding(12)
                        .background(Color(.secondarySystemBackground))
                        .clipShape(RoundedRectangle(cornerRadius: 10))
                        .overlay(
                            RoundedRectangle(cornerRadius: 10)
                                .stroke(Color.secondaryButtonAndText.opacity(0.4), lineWidth: 1)
                        )

                    Divider()

                    // MARK: Paragraph 5 — Action commitment prompt
                    // The user commits to a concrete step to take forward.
                    Group {
                        Text(
                            "Aku mengundang-Mu untuk menyertai langkahku setiap saat. Atas kejadian ini, aku ingin menjaga hatiku tetap teguh di dalam-Mu dengan melakukan …"
                        )
                        .font(.body)
                        .foregroundColor(.primary)

                        TextField("aku akan melakukan...", text: $actionText, axis: .vertical)
                            .lineLimit(3...6)
                            .padding(12)
                            .background(Color(.secondarySystemBackground))
                            .clipShape(RoundedRectangle(cornerRadius: 10))
                            .overlay(
                                RoundedRectangle(cornerRadius: 10)
                                    .stroke(Color.secondaryButtonAndText.opacity(0.4), lineWidth: 1)
                            )
                    }
                }
                .padding(.horizontal, 20)
                .padding(.top, 16)
            }
            .navigationTitle("Jurnal Refleksi")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {

                // MARK: Discard button (✕)
                // If any field has content, show a confirmation alert
                // before closing. If all fields are empty, close immediately.
                ToolbarItem(placement: .topBarLeading) {
                    Button(action: {
                        let isAnyFieldFilled =
                            !thankfulText.isEmpty || !reasonText.isEmpty
                            || !reminderText.isEmpty || !actionText.isEmpty

                        if isAnyFieldFilled {
                            showAlert = true
                        } else {
                            dismiss()
                        }
                    }) {
                        Image(systemName: "xmark")
                            .fontWeight(.bold)
                            .foregroundColor(.red)
                    }
                }

                // MARK: Save button (✓)
                // Constructs a JournalItem from the current state,
                // forwards it to the parent via onSave, then closes.
                ToolbarItem(placement: .topBarTrailing) {
                    Button("", systemImage: "checkmark") {
                        let newItem = JournalItem(
                            emotion: emotion,
                            verse: verse,
                            song: song,
                            thankfulText: thankfulText,
                            reasonText: reasonText,
                            reminderText: reminderText,
                            actionText: actionText
                        )

                        onSave(newItem)
                        dismiss()
                    }
                }
            }
            // MARK: Discard confirmation alert
            .alert("Konfirmasi", isPresented: $showAlert) {
                Button("Hapus Refleksi", role: .destructive) {
                    dismiss()
                }
                Button("Batal", role: .cancel) {
                    // User chose to keep writing — do nothing.
                }
            } message: {
                Text("Apakah anda yakin untuk menghapus refleksi ini?")
            }
        }
    }
}

#Preview {
    JournalingModalView(
        emotion: "Senang",
        verse: "Mazmur 118:18",
        song: "Pelangi Kasihmu",
        thankfulText: .constant(""),
        reasonText: .constant(""),
        reminderText: .constant(""),
        actionText: .constant(""),
        onSave: { _ in }
    )
}
