//
//  JournalClass.swift
//  ReflectIt
//
//  Created by Walker Valentinus Simanjuntak on 04/05/26.
//

import Foundation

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
    var selectedSong: Song?
    var songTitle: String

    /// Clears the draft for a new reflection.
    /// Reuse this one object instead of making a new `JournalClass()`:
    /// pushed screens keep the object they got, so a new one would
    /// split the data between two drafts.
    func reset() {
        id = UUID()
        date = .now
        emotionName = ""
        gratitudeText = ""
        reflectionText = ""
        selfCorrectionText = ""
        hopeText = ""
        verseChapter = ""
        verseDescription = ""
        selectedVerse = nil
        selectedSong = nil
        songTitle = ""
    }

    /// The emotion the user picked, or nil when nothing is picked yet.
    var selectedEmotion: Emotion? {
        Emotion.find(name: emotionName)
    }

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
        self.selectedSong = nil
        self.songTitle = songTitle
    }
}
