//
//  EmotionScreen.swift
//  ReflectIt
//
//  Created by Walker Valentinus Simanjuntak on 29/04/26.
//

import SwiftUI

struct EmotionScreen: View {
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
                EmojiCarouselView()
                Spacer()
            }
            
            PrimaryButton(text: "Selanjutnya") {
                print("Tombol selanjutnya emotion screen jalan!")
            }
            .padding(.horizontal, 27)
            .padding(.bottom, 10)
        }
    }
}

#Preview {
    EmotionScreen()
}
