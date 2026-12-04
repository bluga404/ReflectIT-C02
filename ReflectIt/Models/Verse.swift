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
    let citation: String
    let emotion: EmotionType
}
