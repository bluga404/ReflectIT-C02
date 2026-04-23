//
//  journalModel.swift
//  ReflectIt
//
//  Created by Walker Valentinus Simanjuntak on 23/04/26.
//

import SwiftUI

struct journalModel: Identifiable, Hashable {
    var id = UUID()
    let date: Date
    let emotion: EmotionCategory
    
    // input from reflection step
    var gratitudeText: String
    var reflectionText: String
    var selfCorrectionText: String
    var hopeText: String
    
    // verse and songtitle from thirdscreen
    let verseChapter: String
    let verseDescription: String
    let songTitle: String
}
