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
        ZStack {
            Color.backgroundColor
                .ignoresSafeArea()

            VStack(spacing: 0) {
                Text("Verse\nScreen")
                    .font(.largeTitle)
                    .padding(.top, 20)
                    .padding(.leading, 27)
                    .frame(maxWidth: .infinity, alignment: .leading)

                ScrollView {
                    VStack(spacing: 16) {
                        VerseOverlay(verse: draft.selectedVerse)
                        SongOverlay()
                        StartReflectionOverlay()
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.horizontal, 27)
                    .padding(.vertical, 20)
                }

                PrimaryButton(text: "Mulai Refleksi", image: "arrow.forward", width: 300) {
                    path.append(AppRoute.ReflectionPhase1)
                    print("Emotion: \(draft.emotionName)")
                    print("Verse: \(draft.verseChapter) & \(draft.verseDescription)")
                }
                .frame(maxWidth: 350)
                .frame(minHeight: 80)
            }
        }
        .onAppear {
            if draft.selectedVerse?.emotion != selectedEmotion.type {
                selectVerse()
            }
        }
        .onChange(of: selectedEmotion.type) { _, _ in
            selectVerse()
        }
    }

    private func selectVerse() {
        draft.selectedVerse = verseService.getRandomVerse(for: selectedEmotion)
        draft.verseChapter = draft.selectedVerse?.verseChapter ?? ""
        if let verse = draft.selectedVerse {
            draft.verseDescription = "\(verse.verseContent)\n\n\(verse.citation)"
        } else {
            draft.verseDescription = ""
        }
    }
}

#Preview {
    VerseScreen(path: .constant(NavigationPath()), draft: JournalClass())
}
