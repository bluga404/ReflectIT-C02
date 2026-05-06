//
//  EmojiCard.swift
//  ReflectIt
//
//  Created by Walker Valentinus Simanjuntak on 29/04/26.
//

import SwiftUI

struct EmojiCard: View {
    
    let emotion: Emotion
    var draft: JournalClass
    
    var body: some View {
        Button {
            draft.emotionName = emotion.name
        } label: {
            ZStack {
                RoundedRectangle(cornerRadius: 25)
                    .fill(draft.emotionName == emotion.name ? Color.accentColor.opacity(0.1) : Color.white)
                
                RoundedRectangle(cornerRadius: 25)
                    .stroke(draft.emotionName == emotion.name ? Color.accentColor : Color.clear, lineWidth: 1)
                
                VStack (spacing: 10) {
                    Text(emotion.emoji)
                        .font(.system(size: 40))
                    Text(emotion.name)
                        .font(.title3)
                        .foregroundColor(.primary)
                }
                .padding(10)
            }
            .animation(nil, value: draft.emotionName)
            .shadow(color: .black.opacity(0.1), radius: 3)
        }
        .frame(width: 160, height: 100)
    }
}

#Preview {
    EmojiCard(emotion: Emotion.emotionList[0], draft: JournalClass())
}
