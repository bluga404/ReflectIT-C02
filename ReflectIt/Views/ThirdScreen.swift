//
//  ThirdScreen.swift
//  ReflectIt
//
//  Created by Walker Valentinus Simanjuntak on 11/04/26.
//

import SwiftUI

// MARK: - ThirdScreen

/// The resources and journaling screen — the final step in the reflection flow.
///
/// `ThirdScreen` presents three pieces of content based on the emotion
/// the user selected on ``SecondScreen``:
/// 1. **Bible verse card** — a scripture to meditate on.
/// 2. **Song card** — a worship song recommendation.
/// 3. **Journaling card** — a button that opens ``JournalingModalView``
///    where the user writes their guided reflection.
///
/// When the user saves a reflection inside the modal, a new ``JournalItem``
/// is appended to ``JournalStore``. The "Selesai" button then calls
/// `dismissToRoot()`, jumping directly back to ``FirstScreen`` so the user
/// can immediately see their new history card.
///
/// ## Navigation
/// Like ``SecondScreen``, `ThirdScreen` does **not** own a `NavigationStack`.
/// It lives inside the single stack owned by ``FirstScreen``.
struct ThirdScreen: View {

    // MARK: - Environment

    /// The environment action that resets ``FirstScreen``'s `NavigationPath`
    /// to empty, popping both this screen and ``SecondScreen`` in one step.
    ///
    /// Injected by ``FirstScreen`` via:
    /// `.environment(\.dismissToRoot) { navigationPath = NavigationPath() }`
    @Environment(\.dismissToRoot) private var dismissToRoot

    /// The shared journal store injected from ``ReflectItApp``.
    ///
    /// New ``JournalItem`` entries are appended here when the user saves
    /// a reflection, making them immediately visible on ``FirstScreen``.
    @Environment(JournalStore.self) private var journalStore

    // MARK: - Input

    /// The emotion the user selected on ``SecondScreen``.
    ///
    /// Passed into ``JournalingModalView`` so the reflection prompt reads
    /// *"Today I feel [emotion] because …"*. Also stored in ``JournalItem``
    /// when the reflection is saved.
    var selectedEmoji: EmojiItem?

    // MARK: - Modal state

    /// Controls the presentation of ``JournalingModalView``.
    @State private var showJournalingModal = false

    // MARK: - Form bindings
    // These four strings are owned here and passed as @Binding to
    // JournalingModalView. After a successful save they are reset to ""
    // so the form is blank the next time the modal is opened.

    /// The user's answer to the gratitude prompt.
    @State private var thankfulText = ""

    /// The user's answer to the emotion-reason prompt.
    @State private var reasonText = ""

    /// The user's answer to the verse-reminder prompt.
    @State private var reminderText = ""

    /// The user's answer to the action prompt.
    @State private var actionText = ""

    // MARK: - Content data
    // These constants define which verse and song are shown during this
    // session. In a future version they could be chosen dynamically based
    // on the selected emotion or rotated daily.

    /// The Bible verse reference displayed and saved with the journal entry.
    let bibleVerse = "Mazmur 118:18"

    /// The full text of the Bible verse, displayed on the verse card.
    let bibleVerseContent = "\"Lebih baik berlindung pada TUHAN dari pada percaya kepada manusia.\""

    /// The title of the worship song displayed and saved with the entry.
    let songTitle = "Pelangi Kasihmu"
    
    
    @Environment(\.colorScheme) var colorScheme

    // MARK: - Body

    var body: some View {
        ScrollView {
            VStack(alignment: .center, spacing: 20) {

                // MARK: Bible Verse Card
                // Displays the verse reference and its full text on a
                // semi-transparent branded card with a white border.
                VStack(alignment: .leading, spacing: 12) {
                    HStack(spacing: 8) {
                        Image(systemName: "book.closed.fill")
                            .foregroundColor(.white)
                        Text("Firman Tuhan")
                            .font(.title2.bold())
                            .foregroundColor(.white)
                    }

                    Text(bibleVerseContent)
                        .font(.body)
                        .italic()
                        .foregroundColor(.white)
                        .multilineTextAlignment(.leading)
                        .fixedSize(horizontal: false, vertical: true)

                    Text("— \(bibleVerse)")
                        .font(.footnote)
                        .fontWeight(.semibold)
                        .foregroundColor(.white)
                }
                .padding(20)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(
                    RoundedRectangle(cornerRadius: 16)
                        .fill(Color.primaryButtonAndText.opacity(colorScheme == .dark ? 0.5 : 0.8))
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 16)
                        .stroke(Color.white.opacity(0.9), lineWidth: 1)
                )
                .padding(.horizontal, 20)

                // MARK: Song Card
                // Displays the recommended worship song title.
                VStack(alignment: .leading, spacing: 12) {
                    HStack(spacing: 8) {
                        Image(systemName: "music.note")
                            .foregroundColor(.white)
                        Text("Lagu Untukmu")
                            .font(.title2.bold())
                            .foregroundColor(.white)
                    }

                    Text(songTitle)
                        .font(.body)
                        .foregroundColor(.white)
                }
                .padding(20)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(
                    RoundedRectangle(cornerRadius: 16)
                        .fill(Color.primaryButtonAndText.opacity(colorScheme == .dark ? 0.5 : 0.8))
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 16)
                        .stroke(Color.white.opacity(0.9), lineWidth: 1)
                )
                .padding(.horizontal, 20)

                // MARK: Journaling Card
                // Tapping this button opens JournalingModalView as a sheet.
                // The card uses full opacity to visually stand out as the
                // primary call-to-action on this screen.
                Button(action: {
                    showJournalingModal = true
                }) {
                    VStack(alignment: .leading, spacing: 12) {
                        HStack(spacing: 8) {
                            Image(systemName: "pencil.and.list.clipboard")
                                .foregroundColor(.white)
                            Text("Jurnal Refleksi")
                                .font(.title2.bold())
                                .foregroundColor(.white)

                            Spacer()

                            Image(systemName: "chevron.right")
                                .font(.body)
                                .foregroundColor(.white)
                                .fontWeight(.bold)
                        }

                        Text(
                            "Luangkan waktu sejenak untuk berdoa pada Tuhan dan tuangkan perasaanmu dalam sebuah refleksi rohani."
                        )
                        .font(.body)
                        .foregroundColor(.white)
                        .multilineTextAlignment(.leading)
                        .fixedSize(horizontal: false, vertical: true)
                    }
                    .padding(20)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(
                        RoundedRectangle(cornerRadius: 16)
                            .fill(Color.primaryButtonAndText.opacity(0.9))
                    )
                    .overlay(
                        RoundedRectangle(cornerRadius: 16)
                            .stroke(Color.white, lineWidth: 2)
                    )
                }
                .padding(.horizontal, 20)
                // Present the journaling modal as a sheet.
                // The four text fields are passed as @Binding so the modal
                // can write directly into this view's state. The onSave
                // closure receives the completed JournalItem from the modal
                // and appends it to the shared store.
                .sheet(isPresented: $showJournalingModal) {
                    JournalingModalView(
                        emotion: selectedEmoji?.emojiName ?? "",
                        verse: bibleVerse,
                        song: songTitle,
                        thankfulText: $thankfulText,
                        reasonText: $reasonText,
                        reminderText: $reminderText,
                        actionText: $actionText,
                        onSave: { newItem in
                            // Persist the completed reflection in the shared store.
                            // FirstScreen observes this array and will show the
                            // new card as soon as the user returns there.
                            journalStore.journals.append(newItem)

                            // Reset all text fields so the form is blank
                            // if the user opens the modal again later.
                            thankfulText = ""
                            reasonText = ""
                            reminderText = ""
                            actionText = ""
                        }
                    )
                }

                // MARK: Finish Button
                // Calls dismissToRoot(), which resets FirstScreen's
                // NavigationPath to empty and pops both ThirdScreen and
                // SecondScreen simultaneously, returning to FirstScreen.
                Button(action: {
                    dismissToRoot()
                }) {
                    Text("Selesai")
                        .font(.headline)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 16)
                        .background(Color.primaryButtonAndText.gradient)
                        .clipShape(RoundedRectangle(cornerRadius: 20))
                        .shadow(radius: 1)
                }
                .padding(.horizontal, 20)
                .padding(.top, 10)

            }
            .padding()
        }
    }
}

#Preview {
    ThirdScreen(selectedEmoji: nil)
        .environment(JournalStore())
}
