//
//  Emotion.swift
//  ReflectIt
//
//  Created by Walker Valentinus Simanjuntak on 29/04/26.
//

import Foundation

struct Emotion {
    let id = UUID()
    let emoji: String
    let type: EmotionType
    
    var name: String {
        type.rawValue
    }
    
    static let emotionList: [Emotion] = [
        Emotion(emoji: "😊", type: .senang),
        Emotion(emoji: "😮", type: .terkejut),
        Emotion(emoji: "😢", type: .sedih),
        Emotion(emoji: "😰", type: .takut),
        Emotion(emoji: "🤮", type: .jijik),
        Emotion(emoji: "😤", type: .marah),
        Emotion(emoji: "🫩", type: .muak)
    ]
}
