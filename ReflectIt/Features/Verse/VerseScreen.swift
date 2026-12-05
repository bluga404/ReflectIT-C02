//
//  VerseScreen.swift
//  ReflectIT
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
        FlowScreen(
            step: 2,
            title: "Firman untukmu hari ini",
            buttonTitle: "Mulai Refleksi",
            buttonImage: "arrow.forward",
            tint: selectedEmotion.type.gradientTint
        ) {
            path.append(AppRoute.ReflectionPhase1)
        } content: {
            VStack(spacing: 16) {
                VerseOverlay(verse: draft.selectedVerse)
                if AppFeatures.showSong {
                    SongOverlay(song: draft.selectedSong)
                }
                StartReflectionOverlay()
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
    NavigationStack {
        VerseScreen(path: .constant(NavigationPath()), draft: JournalClass(emotionName: "Sedih"))
    }
}
