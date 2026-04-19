//
//  EmojiModel.swift
//  ReflectIt
//
//  Created by Walker Valentinus Simanjuntak on 12/04/26.
//

import SwiftUI

// MARK: - EmojiItem

/// Represents a single emotion that the user can select.
///
/// Each `EmojiItem` bundles together all the display information
/// needed to render an emotion card: the name, the emoji glyph,
/// the accent color, and a short guiding description shown when
/// the card is expanded.
///
/// `EmojiItem` also owns the canonical list of all available emotions
/// via the ``allEmojis`` static property, making it the single source
/// of truth for every view that needs to display or reference emotions.
struct EmojiItem: Identifiable {

    /// A stable unique identifier generated automatically for each instance.
    let id = UUID()

    /// The human-readable name of the emotion (e.g. "Senang", "Sedih").
    ///
    /// This value is displayed as the card title and is saved
    /// inside ``JournalItem`` when the user completes a reflection.
    let emojiName: String

    /// The emoji glyph that visually represents the emotion (e.g. "😊").
    let emoji: String

    /// The accent color used for the card background and shadow.
    let color: Color

    /// A short, guiding description shown when the card is expanded.
    ///
    /// The description helps users understand when to choose this
    /// emotion before proceeding to the reflection screen.
    let description: String
}

// MARK: - Shared data source

extension EmojiItem {

    /// The canonical list of all available emotions shown on the selection screen.
    ///
    /// This static property is the **single source of truth** for emotion data.
    /// Both ``ExpandingCardListView`` (which renders the cards) and
    /// ``SecondScreen`` (which resolves a selected index back to an ``EmojiItem``)
    /// reference this array directly, preventing any duplication.
    ///
    /// The index of an element in this array corresponds to the
    /// `selectedCardIndex` integer tracked in ``SecondScreen``.
    static let allEmojis: [EmojiItem] = [
        EmojiItem(
            emojiName: "Senang",
            emoji: "😊",
            color: .primaryButtonAndText,
            description:
                "Pilih ini untuk merayakan momen bahagia, rasa syukur, atau ketenangan hati yang sedang kamu rasakan saat ini."
        ),
        EmojiItem(
            emojiName: "Sedih",
            emoji: "😢",
            color: .primaryButtonAndText,
            description:
                "Pilih ini jika kamu merasa terluka, kehilangan, atau sedang ingin mengekspresikan rasa duka yang kamu alami."
        ),
        EmojiItem(
            emojiName: "Marah",
            emoji: "😡",
            color: .primaryButtonAndText,
            description:
                "Pilih emoji ini jika kamu merasakan marah akan sesuatu, benci akan orang lain, atau merasa kesal yang mendalam."
        ),
        EmojiItem(
            emojiName: "Takut",
            emoji: "😨",
            color: .primaryButtonAndText,
            description:
                "Gunakan jika kamu merasa cemas untuk menghadapi situasi yang ada di depanmu."
        ),
        EmojiItem(
            emojiName: "Terkejut",
            emoji: "😲",
            color: .primaryButtonAndText,
            description:
                "Pilih ini jika terjadi sesuatu yang tidak terduga, baik itu hal yang luar biasa maupun hal yang membingungkanmu."
        ),
        EmojiItem(
            emojiName: "Muak",
            emoji: "🥴",
            color: .primaryButtonAndText,
            description:
                "Pilih ini saat kamu merasa sudah mencapai batas kesabaran atau merasa sangat terganggu secara fisik maupun emosional."
        ),
        EmojiItem(
            emojiName: "Jijik",
            emoji: "🤢",
            color: .primaryButtonAndText,
            description:
                "Gunakan jika kamu merasa tidak suka, merendahkan, atau merasa ada sesuatu yang tidak sejalan dengan nilai-nilaimu."
        ),
    ]
}
