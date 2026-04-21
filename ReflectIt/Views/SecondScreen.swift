//
//  SecondScreen.swift
//  ReflectIt
//
//  Created by Walker Valentinus Simanjuntak on 21/04/26.
//

import SwiftUI

struct SecondScreen: View {
    
    struct Emotion: Identifiable {
        let id = UUID()
        let emoji: String
        let name: String
    }
    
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
    @Binding var path: NavigationPath
    
    var body: some View {
        VStack {
            // MARK: Title
            VStack(alignment: .leading) {
                Text("Apa yang kamu")
                    .font(.system(.largeTitle, design: .serif))
                    .fontWeight(.regular)
                    .foregroundStyle(Color.secondaryTextColor)
                    .frame(maxWidth: .infinity, alignment: .leading)
                
                Text("Rasakan?")
                    .font(.system(.largeTitle, design: .serif))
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
                            .frame(width: 140, height: 124)
                            .background(Color.tertiaryTextColor)
                            .cornerRadius(12)
                            .overlay(
                                RoundedRectangle(cornerRadius: 12)
                                    .stroke(Color.gray.opacity(0.3), lineWidth: 1)
                            )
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
                        .frame(width: 242, height: 56)
                        .background(Color.primaryTextColor.gradient)
                        .cornerRadius(30)
                }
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
