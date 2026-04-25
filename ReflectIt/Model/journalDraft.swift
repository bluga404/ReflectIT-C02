//
//  journalDraft.swift.swift
//  ReflectIt
//
//  Created by Walker Valentinus Simanjuntak on 24/04/26.
//

import Foundation

struct JournalDraft {
    var selectedEmotion: EmotionCategory = .senang
    var gratitudeText: String = ""
    var reflectionText: String = ""
    var selfCorrectionText: String = ""
    var hopeText: String = ""
    var verseChapter: String = ""
    var verseDescription: String = ""
    var songTitle: String = ""
    var songNumber: String = ""
    
    // Fungsi untuk merubah Draft menjadi JournalModel siap simpan
    func toJournalModel() -> journalModel {
        return journalModel(
            date: Date(),
            emotion: selectedEmotion,
            gratitudeText: gratitudeText,
            reflectionText: reflectionText,
            selfCorrectionText: selfCorrectionText,
            hopeText: hopeText,
            verseChapter: verseChapter,
            verseDescription: verseDescription,
            songTitle: songTitle
        )
    }
    
    // Fungsi pembantu untuk mengosongkan data
    mutating func reset() {
        self = JournalDraft()
    }
}
