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
    
    /// Short feeling words shown under the name in the list layout.
    var hint: String {
        switch type {
        case .senang: return "Bersyukur, lega"
        case .sedih: return "Berduka, kecewa"
        case .takut: return "Cemas, khawatir"
        case .marah: return "Kesal, terluka"
        }
    }
    
    static let emotionList: [Emotion] = [
        Emotion(emoji: "😊", type: .senang),
        Emotion(emoji: "😢", type: .sedih),
        Emotion(emoji: "😰", type: .takut),
        Emotion(emoji: "😤", type: .marah)
    ]

    static func find(name: String) -> Emotion? {
        emotionList.first { $0.name == name }
    }
}
