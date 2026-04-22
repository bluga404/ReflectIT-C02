//
//  emojiModel.swift
//  ReflectIt
//
//  Created by Walker Valentinus Simanjuntak on 22/04/26.
//

import SwiftUI

struct Emotion: Identifiable {
    let id = UUID()
    let emoji: String
    let emojiName: String
    
    // BE-2 No 1
    let category: EmotionCategory
    var name: String { category.rawValue }
}
