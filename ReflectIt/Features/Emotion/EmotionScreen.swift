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
    
    var body: some View {
        ZStack (alignment: .bottom) {
            Color.backgroundColor
                .ignoresSafeArea()
            
            Text("Apa yang kamu\nrasakan hari ini?")
                .font(.largeTitle)
                .padding(.top, 10)
                .padding(.leading, 27)
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
            
            VStack {
                Spacer()
                EmojiCarouselView(draft: draft)
                Spacer()
            }
            
            // Stays disabled until an emotion is picked (BE-1).
            PrimaryButton(text: "Selanjutnya") {
                path.append(AppRoute.VerseScreen)
            }
            .disabled(draft.selectedEmotion == nil)
            .padding(.horizontal, 27)
            .padding(.bottom, 10)
        }
    }
}

#Preview {
    EmotionScreen(path: .constant(NavigationPath()), draft: JournalClass())
}
