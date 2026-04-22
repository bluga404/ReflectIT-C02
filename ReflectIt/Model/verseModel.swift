//
//  verseModel.swift
//  ReflectIt
//
//  Created by Walker Valentinus Simanjuntak on 22/04/26.
//

import SwiftUI

struct Verse: Identifiable {
    let id = UUID()
    let verseChapter: String
    let verseDescription: String
    
    // BE-2 No 1
    let category: EmotionCategory
    var name: String { category.rawValue }
}
