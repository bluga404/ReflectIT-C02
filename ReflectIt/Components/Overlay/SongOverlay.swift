//
//  SongOverlay.swift
//  ReflectIt
//
//  Created by Walker Valentinus Simanjuntak on 30/04/26.
//

import SwiftUI

struct SongOverlay: View {
    private let songService = SongService()
    
    var body: some View {
        
        let displaySong = songService.getRandomSong() ?? Song.sampleSong
        
        VStack(alignment: .leading, spacing: 8) {
            Text(displaySong.songTitle)
                .font(.body)
                .lineSpacing(4)
                .foregroundColor(.black)
                .multilineTextAlignment(.leading)
            
            HStack(spacing: 6) {
                Image(systemName: "music.note")
                    .font(.caption)
                Text(displaySong.songNumber)
                    .font(.caption)
                    .fontWeight(.bold)
            }
            .foregroundColor(.primaryTextColor.opacity(0.9))
            
        }
        .padding(.horizontal, 24)
        .padding(.vertical, 20)
        .frame(maxWidth: 350, minHeight: 80, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color.tertiaryTextColor)
        )
        .overlay(alignment: .bottomTrailing) {
            quoteIcon(name: "music.quarternote.3").offset(x: -10, y: -10)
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
    SongOverlay()
}
