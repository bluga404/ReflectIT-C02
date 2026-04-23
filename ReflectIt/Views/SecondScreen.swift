//
//  SecondScreen.swift
//  ReflectIt
//
//  Created by Walker Valentinus Simanjuntak on 21/04/26.
//

import SwiftUI

struct SecondScreen: View {
    
    let emotions: [Emotion] = [
        Emotion(emoji: "😊", emojiName: "Senang", category: .senang),
            Emotion(emoji: "😲", emojiName: "Terkejut", category: .terkejut),
            Emotion(emoji: "😤", emojiName: "Marah", category: .marah),
            Emotion(emoji: "🥴", emojiName: "Muak", category: .muak),
            Emotion(emoji: "😢", emojiName: "Sedih", category: .sedih),
            Emotion(emoji: "😰", emojiName: "Takut", category: .takut),
            Emotion(emoji: "🤮", emojiName: "Jijik", category: .jijik),
        ]
    
    @State private var currentIndex: Int = 0
    
    // BE-1 No 3: Save selected emoji index
    @State private var selectedEmojiIndex: Int? = nil
    
    @Binding var path: NavigationPath
    @Binding var selectedCategory: EmotionCategory
    
    let vstack = VStackTitleData.vstackTitleCollection[0]
    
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
                
                // MARK: Emotion Carousel
                Spacer()
                
                VStack(spacing: 16) {
                    let rowCount = Int(ceil(Double(emotions.count) / 2.0)) // Menghitung butuh berapa baris
                    
                    ForEach(0..<rowCount, id: \.self) { rowIndex in
                        HStack(spacing: 16) {
                            let start = rowIndex * 2
                            let end = min(start + 2, emotions.count)
                            
                            ForEach(start..<end, id: \.self) { index in
                                EmotionCard(
                                    emotion: emotions[index],
                                    index: index,
                                    selectedIndex: $selectedEmojiIndex,
                                    selectedCategory: $selectedCategory
                                )
                            }
                        }
                        .frame(maxWidth: 370)
                    }
                }
                Spacer()
                
                
                // MARK: Add Reflection Button
                HStack {
                    Spacer()
                    Button {
                        path.append("third screen")
                    } label: {
                        Text("Selanjutnya")
                            .font(.body.bold())
                            .foregroundColor(.white)
                            .frame(width: 370, height: 56)
                            .background((selectedEmojiIndex == nil ? Color.gray : Color.primaryTextColor).gradient)
                            .cornerRadius(30)
                    }
                    // BE-1 No 1: Button enabled if selectedEmojiIndex != nil
                    .disabled(selectedEmojiIndex == nil)
                    Spacer()
                }
                .padding(.bottom, 5)
                
            }
        }
    }
}

#Preview {
    SecondScreen(path: .constant(NavigationPath()), selectedCategory: .constant(.senang))
}
