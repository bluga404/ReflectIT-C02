//
//  VerseScreen.swift
//  ReflectIt
//
//  Created by Walker Valentinus Simanjuntak on 29/04/26.
//

import SwiftUI

struct VerseScreen: View {
    
    @Binding var path: NavigationPath
    var draft: JournalClass
    
    private let verseService = VerseService()
    private let songService = SongService()
    
    private var selectedEmotion: Emotion {
        draft.selectedEmotion ?? Emotion.emotionList[0]
    }
    
    var body: some View {
        ZStack {
            Color.backgroundColor
                .ignoresSafeArea()

            VStack(spacing: 0) {
                Text("Firman untukmu\nhari ini")
                    .font(.largeTitle)
                    .padding(.top, 20)
                    .padding(.leading, 27)
                    .frame(maxWidth: .infinity, alignment: .leading)

                ScrollView {
                    VStack(spacing: 16) {
                        VerseOverlay(verse: draft.selectedVerse)
                        SongOverlay(song: draft.selectedSong)
                        StartReflectionOverlay()
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.horizontal, 27)
                    .padding(.vertical, 20)
                }

                PrimaryButton(text: "Mulai Refleksi", image: "arrow.forward", width: 300) {
                    path.append(AppRoute.ReflectionPhase1)
                }
                .frame(maxWidth: 350)
                .frame(minHeight: 80)
            }
        }
        .onAppear {
            // Pick new content only when the emotion changed since last time.
            if draft.selectedVerse?.emotion != selectedEmotion.type || draft.selectedSong == nil {
                selectContent()
            }
        }
    }

    private func selectContent() {
        let verse = verseService.getRandomVerse(for: selectedEmotion)
        draft.selectedVerse = verse
        draft.verseChapter = verse?.verseChapter ?? ""
        draft.verseDescription = verse.map { "\($0.verseContent)\n\n\($0.citation)" } ?? ""
        
        let song = songService.getRandomSong(for: selectedEmotion.type)
        draft.selectedSong = song
        draft.songTitle = song.map { "\($0.songTitle) (\($0.songNumber))" } ?? ""
    }
}

#Preview {
    VerseScreen(path: .constant(NavigationPath()), draft: JournalClass(emotionName: "Sedih"))
}
