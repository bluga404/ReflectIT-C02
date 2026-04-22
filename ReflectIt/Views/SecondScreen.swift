//
//  SecondScreen.swift
//  ReflectIt
//
//  Created by Walker Valentinus Simanjuntak on 21/04/26.
//

import SwiftUI

struct SecondScreen: View {
    
    let emotions: [Emotion] = [
            Emotion(emoji: "😊", name: "Senang"),
            Emotion(emoji: "😲", name: "Terkejut"),
            Emotion(emoji: "😤", name: "Marah"),
            Emotion(emoji: "🥴", name: "Muak"),
            Emotion(emoji: "😢", name: "Sedih"),
            Emotion(emoji: "😰", name: "Takut"),
            Emotion(emoji: "🤮", name: "Jijik"),
        ]
    
    @State private var currentIndex: Int = 0
    
    // BE-1 No 3: Save selected emoji index
    @State private var selectedEmojiIndex: Int? = nil
    
    @Binding var path: NavigationPath
    
    let vstack = VStackTitleData.vstackTitleCollection[0]
    
    var body: some View {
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
            
            // MARK: Emotion Carousel
            Spacer()
            
            VStack(spacing: 16) {
                let rowCount = Int(ceil(Double(emotions.count) / 2.0)) // Menghitung butuh berapa baris
                
                ForEach(0..<rowCount, id: \.self) { rowIndex in
                    HStack(spacing: 16) {
                        let start = rowIndex * 2
                        let end = min(start + 2, emotions.count)
                        
                        ForEach(start..<end, id: \.self) { index in
                            let emotion = emotions[index]
                            
                            VStack {
                                Text(emotion.emoji)
                                    .font(.system(size: 50))
                                
                                Text(emotion.name)
                                    .font(.body)
                                    .fontWeight(.medium)
                                    .foregroundStyle(Color.secondaryTextColor)
                            }
                            .padding(24)
                            .frame(width: 160, height: 124)
                            .background(Color.tertiaryTextColor)
                            .cornerRadius(12)
                            .overlay(
                                RoundedRectangle(cornerRadius: 12)
                                // BE-1 No 2: Border color changed when clicked
                                    .stroke(selectedEmojiIndex == index ? Color.primaryTextColor : Color.gray.opacity(0.3), lineWidth: 1)
                            )
                            // BE-1 No 2: action
                            .onTapGesture {
                                selectedEmojiIndex = index
                            }
                        }
                    }
                    .frame(maxWidth: .infinity)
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
                        .frame(width: 330, height: 56)
                        .background((selectedEmojiIndex == nil ? Color.gray : Color.primaryTextColor).gradient)
                        .cornerRadius(30)
                }
                // BE-1 No 1: Button enabled if selectedEmojiIndex != nil
                .disabled(selectedEmojiIndex == nil)
                Spacer()
            }
            .padding(.bottom, 5)

        }
        .padding(.horizontal)
        .background(Color.backgroundColor)
    }
}

#Preview {
    SecondScreen(path: .constant(NavigationPath()))
}
