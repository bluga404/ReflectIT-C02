//
//  EmotionCard.swift
//  ReflectIt
//
//  Created by Walker Valentinus Simanjuntak on 22/04/26.
//

import SwiftUI

struct EmotionCard: View {
    let emotion: Emotion
    let index: Int
    @Binding var selectedIndex: Int?
    @Binding var selectedCategory: EmotionCategory
    
    var isSelected: Bool {
        selectedIndex == index
    }
    
    var body: some View {
        VStack {
            Text(emotion.emoji)
                .font(.system(size: 50))
            
            Text(emotion.emojiName)
                .font(.body)
                .fontWeight(.medium)
                .foregroundStyle(Color.secondaryTextColor)
        }
        .padding(24)
        .frame(width: 180, height: 124)
        .background(Color.tertiaryTextColor)
        .cornerRadius(12)
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(isSelected ? Color.primaryTextColor : Color.gray.opacity(0.3),
                        lineWidth: isSelected ? 3 : 1)
        )
        .contentShape(Rectangle()) // Agar area kosong di dalam kartu tetap bisa diklik
        .onTapGesture {
            selectedIndex = index
            selectedCategory = emotion.category
        }
    }
}

//#Preview {
//    EmotionCard()
//}
