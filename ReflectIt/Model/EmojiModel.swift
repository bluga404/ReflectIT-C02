//
//  EmojiModel.swift
//  ReflectIt
//
//  Created by Walker Valentinus Simanjuntak on 12/04/26.
//

import SwiftUI

// Model: Data Structure representing each emotions
struct EmojiItem: Identifiable {
    let id = UUID()
    let emojiName: String
    let emoji: String
    let color: Color
    let description: String
}



