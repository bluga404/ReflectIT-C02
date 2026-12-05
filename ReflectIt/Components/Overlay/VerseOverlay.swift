//
//  VerseOverlay.swift
//  ReflectIT
//
//  Created by Walker Valentinus Simanjuntak on 29/04/26.
//

import SwiftUI

struct VerseOverlay: View {
    
    let verse: Verse?
    
    var body: some View {
        Group {
            if let verse {
                VStack(alignment: .leading, spacing: 8) {
                    Text(verse.verseContent)
                        .appText(.scripture)
                        .foregroundColor(.secondaryTextColor)
                        .multilineTextAlignment(.leading)
                    
                    Label(verse.verseChapter, systemImage: "book.closed.fill")
                        .appText(.label)
                        .foregroundColor(.primaryTextColor)

                    Text(verse.citation)
                        .appText(.note)
                        .foregroundColor(.primaryTextColor)
                }
            } else {
                Text("Ayat untuk perasaan ini belum tersedia.")
                    .appText(.scripture)
                    .foregroundColor(.secondaryTextColor)
                    .multilineTextAlignment(.leading)
            }
        }
        .infoCard()
        .overlay(alignment: .topLeading) {
            QuoteIcon(name: "quote.opening").offset(x: 10, y: 10)
        }
        .overlay(alignment: .bottomTrailing) {
            QuoteIcon(name: "quote.closing").offset(x: -10, y: -10)
        }
        .accessibilityElement(children: .combine)
    }
}

#Preview {
    VerseOverlay(verse: VerseService().getRandomVerse(for: Emotion.emotionList[0]))
        .padding()
        .background(Color.backgroundColor)
}
