//
//  verseModel.swift
//  ReflectIt
//
//  Created by Walker Valentinus Simanjuntak on 22/04/26.
//

import SwiftUI

struct Verse: Codable, Identifiable {
    var id: UUID = UUID() 
    let verseChapter: String
    let verseDescription: String
    let label: String
    
    // Properti ini yang bikin error karena tidak ada di JSON
    // Kita buat dia menjadi computed property saja agar aman
    var category: EmotionCategory {
        EmotionCategory.allCases.first { $0.rawValue.lowercased() == label.lowercased() } ?? .senang
    }
    
    var name: String { category.rawValue }
    
    enum CodingKeys: String, CodingKey {
        case verseDescription, verseChapter, label
    }
}
