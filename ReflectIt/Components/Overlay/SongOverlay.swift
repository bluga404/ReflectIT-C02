//
//  SongOverlay.swift
//  ReflectIT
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
                    .foregroundColor(.secondaryTextColor)
                    .multilineTextAlignment(.leading)
                
                Label(song.songNumber, systemImage: "music.note")
                    .font(.caption.bold())
                    .foregroundColor(.primaryTextColor)
            } else {
                Text("Lagu untuk perasaan ini belum tersedia.")
                    .font(.body)
                    .foregroundColor(.secondaryTextColor)
                    .multilineTextAlignment(.leading)
            }
        }
        .infoCard()
        .overlay(alignment: .bottomTrailing) {
            QuoteIcon(name: "music.quarternote.3").offset(x: -10, y: -10)
        }
        .accessibilityElement(children: .combine)
    }
}

#Preview {
    SongOverlay(song: Song.sampleSong)
        .padding()
        .background(Color.backgroundColor)
}
