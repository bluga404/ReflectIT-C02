//
//  EmojiCarouselView.swift
//  ReflectIt
//
//  Created by Walker Valentinus Simanjuntak on 29/04/26.
//

import SwiftUI

struct EmojiCarouselView: View {
    let emotions = Emotion.emotionList
    var chunkedEmotions: [[Emotion]] {
        stride(from: 0, to: emotions.count, by: 2).map {
            Array(emotions[$0..<min($0+2, emotions.count)])
        }
    }
    
    var body: some View {
        VStack (spacing: 20) {
            // Loop pertama: take 'baris' (row) from chunked data
            // chunkedEmotions contains Array inside an Array, ex: [[Senang, Sedih], [Takut, Marah]]
            ForEach(chunkedEmotions, id: \.self[0].id) { row in
                HStack (spacing: 40){
                    // Loop kedua: Take every 'item' emotion inside the chunkedEmotions
                    ForEach(row, id: \.id) { item in
                        EmojiCard(emotion: item)
                    }
                }
                .frame(maxWidth: .infinity)
            }
        }
    }
}

#Preview {
    EmojiCarouselView()
}
