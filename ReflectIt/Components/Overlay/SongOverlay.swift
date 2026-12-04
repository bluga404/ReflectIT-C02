//
//  SongOverlay.swift
//  ReflectIt
//
//  Created by Walker Valentinus Simanjuntak on 30/04/26.
//

import SwiftUI

struct SongOverlay: View {
    
    /// The song picked for this journal. Picked once in `VerseScreen`
    /// so it does not change when the view redraws.
    let song: Song?
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            if let song {
                Text(song.songTitle)
                    .font(.body)
                    .lineSpacing(4)
                    .foregroundColor(.black)
                    .multilineTextAlignment(.leading)
                
                HStack(spacing: 6) {
                    Image(systemName: "music.note")
                        .font(.caption)
                    Text(song.songNumber)
                        .font(.caption)
                        .fontWeight(.bold)
                }
                .foregroundColor(.primaryTextColor.opacity(0.9))
            } else {
                Text("Lagu untuk perasaan ini belum tersedia.")
                    .font(.body)
                    .foregroundColor(.black)
                    .multilineTextAlignment(.leading)
            }
        }
        .padding(.horizontal, 24)
        .padding(.vertical, 20)
        .frame(maxWidth: 350, minHeight: 80, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color.tertiaryTextColor)
        )
        .overlay(alignment: .bottomTrailing) {
            QuoteIcon(name: "music.quarternote.3").offset(x: -10, y: -10)
        }
    }
}

#Preview {
    SongOverlay(song: Song.sampleSong)
}
