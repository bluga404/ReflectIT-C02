//
//  EmotionScreen.swift
//  ReflectIt
//
//  Created by Walker Valentinus Simanjuntak on 29/04/26.
//

import SwiftUI

struct EmotionScreen: View {
    
    @Binding var path: NavigationPath
    var draft: JournalClass
    let emotions = Emotion.emotionList
    
    var body: some View {
        // MARK: Navigation Stack
        ZStack (alignment: .bottom) {
            Color.backgroundColor
                .ignoresSafeArea()
            
            Text("Emotion\nScreen")
                .font(.largeTitle)
                .padding(.top, 10)
                .padding(.leading, 27)
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
            
            VStack {
                Spacer()
                EmojiCarouselView(draft: draft)
                Spacer()
            }
            
            PrimaryButton(text: "Selanjutnya") {
                path.append(AppRoute.VerseScreen)
                print("Emotion: \(draft.emotionName)")
            }
            .padding(.horizontal, 27)
            .padding(.bottom, 10)
        }
    }
}

#Preview {
    EmotionScreen(path: .constant(NavigationPath()), draft: JournalClass())
}
