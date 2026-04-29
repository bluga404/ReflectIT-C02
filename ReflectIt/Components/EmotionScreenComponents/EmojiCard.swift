//
//  EmojiCard.swift
//  ReflectIt
//
//  Created by Walker Valentinus Simanjuntak on 29/04/26.
//

import SwiftUI

struct EmojiCard: View {
    
    let emotion: Emotion
    
    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 25)
                .fill(Color.white)
                .shadow(radius: 10)
            
            VStack (spacing: 10) {
                Text(emotion.emoji)
                    .font(.system(size: 40))
                Text(emotion.name)
                    .font(.title)
            }
            .padding(10)
            .multilineTextAlignment(.center)
        }
        .frame(width: 130, height: 130)
    }
}

#Preview {
    EmojiCard(emotion: Emotion.emotionList[0])
}
