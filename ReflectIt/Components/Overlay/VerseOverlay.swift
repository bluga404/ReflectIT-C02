//
//  VerseOverlay.swift
//  ReflectIt
//
//  Created by Walker Valentinus Simanjuntak on 29/04/26.
//

import SwiftUI

struct VerseOverlay: View {
    
    var emotion: Emotion
    var draft: JournalClass
    private let verseService = VerseService()
    
    var body: some View {
        
        let displayVerse = verseService.getVerse(for: emotion)
        
        Group {
            if let displayVerse {
                VStack(alignment: .leading, spacing: 8) {
                    Text(displayVerse.verseContent)
                        .font(.body)
                        .lineSpacing(4)
                        .foregroundColor(.black)
                        .multilineTextAlignment(.leading)
                    
                    HStack(spacing: 6) {
                        Image(systemName: "book.closed.fill")
                            .font(.caption)
                        Text(displayVerse.verseChapter)
                            .font(.caption)
                            .fontWeight(.bold)
                    }
                    .foregroundColor(.primaryTextColor.opacity(0.9))
                }
            } else {
                VStack(alignment: .leading, spacing: 8) {
                    Text("Verse not available for this emotion yet.")
                        .font(.body)
                        .foregroundColor(.black)
                        .multilineTextAlignment(.leading)
                }
            }
        }
        .padding(.horizontal, 24)
        .padding(.vertical, 20)
        .frame(maxWidth: 350, minHeight: 80, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color.tertiaryTextColor)
        )
        .overlay(alignment: .topLeading) {
            quoteIcon(name: "quote.opening").offset(x: 10, y: 10)
        }
        .overlay(alignment: .bottomTrailing) {
            quoteIcon(name: "quote.closing").offset(x: -10, y: -10)
        }
    }
    
    @ViewBuilder
    func quoteIcon(name: String) -> some View {
        Image(systemName: name)
            .resizable()
            .scaledToFit()
            .frame(width: 30, height: 30)
            .foregroundColor(.primaryTextColor)
            .opacity(0.1)
    }
}

#Preview {
    VerseOverlay(emotion: .init(emoji: "🫩", type: .muak), draft: JournalClass())
}
