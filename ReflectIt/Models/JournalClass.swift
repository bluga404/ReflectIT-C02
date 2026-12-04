//
//  JournalClass.swift
//  ReflectIt
//
//  Created by Walker Valentinus Simanjuntak on 04/05/26.
//

import Foundation
import SwiftData

@Observable
final class JournalClass {
    var id: UUID
    var date: Date
    var emotionName: String
    
    var gratitudeText: String
    var reflectionText: String
    var selfCorrectionText: String
    var hopeText: String
    
    var verseChapter: String
    var verseDescription: String
    var selectedVerse: Verse?
    var songTitle: String

    init(
        id: UUID = UUID(),
        date: Date = .now,
        emotionName: String = "",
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
        self.gratitudeText = gratitudeText
        self.reflectionText = reflectionText
        self.selfCorrectionText = selfCorrectionText
        self.hopeText = hopeText
        self.verseChapter = verseChapter
        self.verseDescription = verseDescription
        self.selectedVerse = nil
        self.songTitle = songTitle
    }
}
