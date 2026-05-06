//
//  VerseScreen.swift
//  ReflectIt
//
//  Created by Walker Valentinus Simanjuntak on 29/04/26.
//

import SwiftUI

struct VerseScreen: View {
    
    @Binding var path: NavigationPath
    var selectedEmotion: Emotion {
        Emotion.emotionList.first { $0.name == draft.emotionName } ?? Emotion.emotionList[0]
    }
    let verseService = VerseService()
    var draft: JournalClass
    
    
    var body: some View {
        // MARK: Navigation Stack
        ZStack (alignment: .bottom) {
            Color.backgroundColor
                .ignoresSafeArea()
            
            Text("Verse\nScreen")
                .font(.largeTitle)
                .padding(.top, 20)
                .padding(.leading, 27)
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
            
            VStack {
                Spacer()
                VerseOverlay(emotion: selectedEmotion, draft: draft)
                SongOverlay()
                Spacer()
            }
            
            StartReflectionOverlay()
            
            PrimaryButton(text: "Mulai Refleksi", image: "arrow.forward", width: 300) {
                path.append(AppRoute.ReflectionPhase1)
                print("Emotion: \(draft.emotionName)")
                print("Verse: \(draft.verseChapter) & \(draft.verseDescription)")
            }
            .frame(maxWidth: 350)
            .frame(minHeight: 80)
        }
        .onAppear() {
            if let foundVerse = verseService.getVerse(for: selectedEmotion) {
                draft.verseChapter = foundVerse.verseChapter
                draft.verseDescription = foundVerse.verseContent
            }
        }
    }
}

#Preview {
    VerseScreen(path: .constant(NavigationPath()), draft: JournalClass())
}
