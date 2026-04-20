//
//  JournalModel.swift
//  ReflectIt
//
//  Created by Walker Valentinus Simanjuntak on 18/04/26.
//

import Foundation
import Observation

// MARK: - JournalItem

/// An immutable record of a single completed reflection session.
///
/// A `JournalItem` is created when the user taps the save (✓) button
/// inside ``JournalingModalView``. It captures a snapshot of everything
/// the user experienced and wrote during that session:
///
/// - The emotion they selected on ``SecondScreen``
/// - The Bible verse and worship song suggested on ``ThirdScreen``
/// - Their four written reflection answers
///
/// The four reflection text fields are mutable so the user can edit a saved entry from the history screen. It is appended to
/// ``JournalStore/journals`` and displayed as a history card on ``FirstScreen``.
struct JournalItem: Identifiable {

    /// A stable unique identifier generated automatically for each entry.
    let id = UUID()

    /// The exact date and time when the reflection was saved.
    ///
    /// Displayed in a localised Indonesian format on ``JournalHistoryCardView``
    /// and ``JournalSummaryModalView``.
    let date = Date()

    /// The name of the emotion the user selected (e.g. "Senang", "Sedih").
    ///
    /// Sourced from ``EmojiItem/emojiName`` of the card chosen on ``SecondScreen``.
    let emotion: String

    /// The reference of the Bible verse suggested during the session
    /// (e.g. "Mazmur 118:18").
    let verse: String

    /// The title of the worship song suggested during the session
    /// (e.g. "Pelangi Kasihmu").
    let song: String

    /// The user's answer to the gratitude prompt:
    /// *"I want to thank You because today You have …"*
    /// Editable after creation.
    var thankfulText: String

    /// The user's answer to the emotion-reason prompt:
    /// *"Today I feel [emotion] because …"*
    /// Editable after creation.
    var reasonText: String

    /// The user's answer to the verse-reminder prompt:
    /// *"Through [verse], I am reminded to …"*
    /// Editable after creation.
    var reminderText: String

    /// The user's answer to the action prompt:
    /// *"I will keep my heart steadfast by doing …"*
    /// Editable after creation.
    var actionText: String
}

// MARK: - JournalStore

/// The shared, observable store that holds all saved reflection entries.
///
/// `JournalStore` acts as the **single source of truth** for journal data
/// across the entire app. It is created once in ``ReflectItApp`` and
/// injected into the SwiftUI environment via `.environment(journalStore)`,
/// so any view can read or write it without passing data through
/// every layer of the view hierarchy.
///
/// ## How data flows
/// 1. ``ThirdScreen`` writes: `journalStore.journals.append(newItem)`
///    when the user saves a reflection inside ``JournalingModalView``.
/// 2. ``FirstScreen`` reads: `journalStore.journals` to render
///    the list of ``JournalHistoryCardView`` cards.
///
/// Because the class is marked `@Observable`, SwiftUI automatically
/// re-renders any view that reads `journals` the moment it changes.
@Observable
class JournalStore {

    /// The ordered list of all completed reflection entries.
    ///
    /// New entries are appended to the end; ``FirstScreen`` displays
    /// them in reverse order (newest first) using `.reversed()`.
    var journals: [JournalItem] = []

    /// A signal flag that ``FirstScreen`` observes to pop the entire
    /// navigation stack back to the root view.
    ///
    /// Set to `true` by ``ReflectionFlowView`` when the user taps "Selesai"
    /// on Step 5 after saving a new ``JournalItem``.
    /// ``FirstScreen`` resets it back to `false` after resetting its
    /// `NavigationPath`, so the flag is ready for the next reflection session.
    var popToRoot = false
}
