//
//  JournalModel.swift
//  ReflectIt
//
//  Created by Walker Valentinus Simanjuntak on 29/04/26.
//

import Foundation
import SwiftData

@Model
final class JournalModel {
    var id: UUID
    var date: Date
    var emotionName: String
    var emotionEmoji: String
    
    var gratitudeText: String
    var reflectionText: String
    var selfCorrectionText: String
    var hopeText: String
    
    var verseChapter: String
    var verseDescription: String
    var songTitle: String
    
    init(
        id: UUID = UUID(),
        date: Date = .now,
        emotionName: String = "",
        emotionEmoji: String = "",
        gratitudeText: String = "",
        reflectionText: String = "",
        selfCorrectionText: String = "",
        hopeText: String = "",
        verseChapter: String = "",
        verseDescription: String = "",
        songTitle: String = ""
    ) {
        self.id = id
        self.date = date
        self.emotionName = emotionName
        self.emotionEmoji = emotionEmoji
        self.gratitudeText = gratitudeText
        self.reflectionText = reflectionText
        self.selfCorrectionText = selfCorrectionText
        self.hopeText = hopeText
        self.verseChapter = verseChapter
        self.verseDescription = verseDescription
        self.songTitle = songTitle
    }
}

extension JournalModel {
    /// The saved feeling as a type, or nil for an unknown name.
    var emotionType: EmotionType? { EmotionType(rawValue: emotionName) }
}
