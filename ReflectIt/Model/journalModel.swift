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
    let gratitudeText: String
    let reflectionText: String
    let selfCorrectionText: String
    let hopeText: String
    
    // verse and songtitle from thirdscreen
    let verseChapter: String
    let songTitle: String
}
