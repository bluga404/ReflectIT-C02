//
//  JournalModel.swift
//  ReflectIt
//
//  Created by Walker Valentinus Simanjuntak on 29/04/26.
//

import SwiftUI

struct JournalModel {
    var id = UUID()
    let date: Date
    let emotion: Emotion
    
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
