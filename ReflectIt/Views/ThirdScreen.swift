//
//  ThirdScreen.swift
//  ReflectIt
//
//  Created by Walker Valentinus Simanjuntak on 21/04/26.
//

import SwiftUI

struct ThirdScreen: View {
    
    // MARK: - Sample Data
    @State private var verse: Verse?
    @State private var song: Song?
    
    let callToActionText = "Luangkan waktumu sejenak untuk melakukan refleksi dari perasaanmu hari ini"
    
    let vstack = VStackTitleData.vstackTitleCollection[1]
    
    @Binding var path: NavigationPath
    let selectedEmotion: EmotionCategory
    
    @Binding var savedVerseDescription: String
    @Binding var savedVerseChapter: String
    @Binding var savedSongTitle: String
    
    var body: some View {
        ZStack {
            Color.backgroundColor
                .ignoresSafeArea()
            VStack {
                // MARK: Title
                VStack(alignment: .leading) {
                    Spacer()
                        .frame(height: 20)
                    Text(vstack.title)
                        .font(.system(.title, design: .serif))
                        .fontWeight(.regular)
                        .foregroundStyle(Color.secondaryTextColor)
                        .frame(maxWidth: .infinity, alignment: .leading)
                    
                    Text(vstack.title2)
                        .font(.system(.title, design: .serif))
                        .italic()
                        .foregroundStyle(Color.primaryTextColor)
                        .frame(maxWidth: .infinity, alignment: .leading)
                }
                .padding(.horizontal)
                .padding(.bottom, 10)
                
                // MARK: Verse and Song Card
                
                if let currentVerse = verse, let currentSong = song {
                    VStack(spacing: 24) {
                        VStack(spacing: 0) {
                            VStack(alignment: .leading, spacing: 12) {
                                Text(currentVerse.verseDescription) // Gunakan currentVerse
                                    .font(.system(.title3, weight: .bold))
                                    .foregroundColor(Color.secondaryTextColor)
                                    .multilineTextAlignment(.leading)
                                    .fixedSize(horizontal: false, vertical: true)
                                
                                Text(currentVerse.verseChapter) // Gunakan currentVerse
                                    .font(.subheadline).bold()
                                    .foregroundColor(Color.verseTextColor)
                                
                                Divider().opacity(0.9)
                                
                                VStack(alignment: .leading, spacing: 12) {
                                    Text("Lagu Rekomendasi")
                                        .font(.system(.body, weight: .regular))
                                        .foregroundColor(Color.secondaryTextColor)
                                    
                                    Text(currentSong.songTitle) // Gunakan currentSong
                                        .font(.system(.title3, weight: .bold))
                                        .foregroundColor(Color.secondaryTextColor)
                                    
                                    Text(currentSong.songNumber) // Gunakan currentSong
                                        .font(.system(.body, weight: .regular))
                                        .foregroundColor(Color.secondaryTextColor)
                                }
                                
                            }
                            .frame(width: 370)
                            .padding(.vertical, 40)
                            .frame(minHeight: 400)
                            .background(Color.backgroundColor)
                            .cornerRadius(80)
                            .overlay(alignment: .topLeading) {
                                Image(systemName: "quote.opening")
                                    .resizable()
                                    .scaledToFit()
                                    .frame(width: 60, height: 60)
                                    .foregroundColor(Color.primaryTextColor)
                                    .opacity(0.1)
                                    .offset(x: 0, y: -10)
                            }
                            .overlay(alignment: .bottomTrailing) {
                                Image(systemName: "quote.closing")
                                    .resizable()
                                    .scaledToFit()
                                    .frame(width: 60, height: 60)
                                    .foregroundColor(Color.primaryTextColor)
                                    .opacity(0.1)
                                    .offset(x: 0, y: -20)
                            }
                        }
                    }
                } else {
                    ProgressView()
                        .frame(height: 350)
                }
                
                
                // MARK: Start Reflection Button
                VStack {
                    Button {
                        path.append("third screen 1")
                    } label: {
                        Text("Mulai Refleksi")
                            .font(.body.bold())
                            .foregroundColor(.white)
                            .frame(width: 370, height: 56)
                            .background((Color.primaryTextColor).gradient)
                            .cornerRadius(30)
                    }
                    Spacer()
                }
            }
            .task {
                let v = VerseData.verseCollection
                    .filter({ $0.category == selectedEmotion })
                    .randomElement()
                
                let s = SongData.songCollection
                    .filter({ $0.category == selectedEmotion })
                    .randomElement()
                
                self.verse = v
                self.song = s
                
                if let selectedVerse = v {
                    savedVerseDescription = selectedVerse.verseDescription
                    savedVerseChapter = selectedVerse.verseChapter
                }
                
                if let selectedSong = s {
                    savedSongTitle = selectedSong.songTitle
                }
            }
        }
    }
}

#Preview {
    ThirdScreen(path: .constant(NavigationPath()), selectedEmotion: .senang, savedVerseDescription: .constant(""), savedVerseChapter: .constant(""), savedSongTitle: .constant(""))
}
