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
        VStack {
            // MARK: Title
            VStack(alignment: .leading) {
                Spacer()
                    .frame(height: 40)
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
                        .frame(width: 330)
                        .padding(.vertical, 40)
                        .frame(minHeight: 400)
                        .background(Color.backgroundColor)
                        .cornerRadius(12)
                        .overlay(alignment: .topLeading) {
                            Image(systemName: "quote.opening")
                                .resizable()
                                .scaledToFit()
                                .frame(width: 60, height: 60)
                                .foregroundColor(Color.primaryTextColor)
                                .opacity(0.1)
                                .offset(x: -10, y: -10)
                        }
                        .overlay(alignment: .bottomTrailing) {
                            Image(systemName: "quote.closing")
                                .resizable()
                                .scaledToFit()
                                .frame(width: 60, height: 60)
                                .foregroundColor(Color.primaryTextColor)
                                .opacity(0.1)
                                .offset(x: -10, y: -70)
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
                    VStack (spacing: 30){
                        Text("Luangkan waktumu sejenak untuk melakukan refleksi dari perasaanmu hari ini")
                            .font(.system(.headline, design: .serif))
                            .fontWeight(.regular)
                            .foregroundColor(Color.tertiaryTextColor)
                            .multilineTextAlignment(.center)
                            .lineSpacing(4)
                        
                    HStack {
                            Text("Mulai Refleksi")
                                .fontWeight(.semibold)
                            Image(systemName: "arrow.right")
                        }
                        .font(.headline)
                        .foregroundColor(Color.primaryTextColor)
                        .frame(maxWidth: .infinity)
                        .frame(height: 40)
                        .background(Color.white)
                        .cornerRadius(30)
                    }
                    .padding(30)
                    .frame(width: 330, height: 200)
                    .background(Color.primaryTextColor.gradient)
                    .cornerRadius(30)
                }
                Spacer()
            }
        }
        .padding(.horizontal)
        .background(Color.backgroundColor)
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

#Preview {
    ThirdScreen(path: .constant(NavigationPath()), selectedEmotion: .senang, savedVerseDescription: .constant(""), savedVerseChapter: .constant(""), savedSongTitle: .constant(""))
}
