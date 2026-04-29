//
//  VerseScreen.swift
//  ReflectIt
//
//  Created by Walker Valentinus Simanjuntak on 29/04/26.
//

import SwiftUI

struct VerseScreen: View {
    
    let staticEmotion = Emotion.emotionList[0]
    let verseService = VerseService()
    
    var body: some View {
        // MARK: Navigation Stack
        ZStack (alignment: .bottom) {
            Color.backgroundColor
                .ignoresSafeArea()
            
            Text("Emotion\nScreen")
                .padding(.top, 20)
                .padding(.leading, 27)
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
            
            VStack {
                Spacer()
                VerseOverlay()
                SongOverlay()
                Spacer()
            }
            
            PrimaryButton(text: "Selanjutnya") {
                print("Tombol selanjutnya verse screen jalan!")
            }
            .frame(maxWidth: 350)
            .frame(minHeight: 80)
        }
    }
}

#Preview {
    VerseScreen()
}
