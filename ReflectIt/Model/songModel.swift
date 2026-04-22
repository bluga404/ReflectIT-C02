//
//  songModel.swift
//  ReflectIt
//
//  Created by Walker Valentinus Simanjuntak on 22/04/26.
//

import SwiftUI

struct Song: Identifiable {
    let id = UUID()
    let songTitle: String
    let songNumber: String
    
    // BE-2 No 1
    let category: EmotionCategory
    var name: String { category.rawValue }
}
