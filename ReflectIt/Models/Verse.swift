//
//  Verse.swift
//  ReflectIt
//
//  Created by Walker Valentinus Simanjuntak on 29/04/26.
//

import Foundation

struct Verse {
    let id = UUID()
    let verseChapter: String
    let verseContent: String
    let emotion: EmotionType
    
    static let sampleVerse = Verse(
        verseChapter: "Efesus 5:20",
        verseContent: "Ucaplah syukur senantiasa atas segala sesuatu dalam nama Tuhan kita Yesus Kristus kepada Allah dan Bapa kita.",
        emotion: .senang
    )
}
