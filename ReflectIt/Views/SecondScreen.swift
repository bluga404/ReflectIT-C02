//
//  SwiftUIView.swift
//  ReflectIt
//
//  Created by Walker Valentinus Simanjuntak on 11/04/26.
//

import SwiftUI

struct Emotion: Identifiable {
    let id = UUID()
    let emoji: String
    let name: String
}

struct SecondScreen: View {

    let emotions: [Emotion] = [
        Emotion(emoji: "😡", name: "Marah"),
        Emotion(emoji: "😢", name: "Sedih"),
        Emotion(emoji: "😏", name: "Jijik"),
        Emotion(emoji: "🤢", name: "Muak"),
        Emotion(emoji: "😊", name: "Senang"),
        Emotion(emoji: "😨", name: "Takut"),
        Emotion(emoji: "😲", name: "Terkejut"),
    ]

    @State private var selectedEmotion: Emotion? = nil
    @State private var navigateToNext: Bool = false
    @State private var currentIndex: Int = 0

    var body: some View {
        NavigationStack {
            VStack(spacing: 32) {

                // Text
                Text("Halo, bagaimana perasaan mu hari ini?")
                    .font(.title2)
                    .fontWeight(.semibold)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 24)
                    .padding(.top, 40)

                Spacer()

                // Emotion Carousel
                TabView(selection: $currentIndex) {
                    ForEach(emotions.indices, id: \.self) { index in
                        let emotion = emotions[index]
                        VStack(spacing: 12) {
                            Text(emotion.emoji)
                                .font(.system(size: 120))
                                .padding(24)
                                .background(
                                    Circle()
                                        .fill(Color.accentColor.opacity(0.2))
                                )
                                .overlay(
                                    Circle()
                                        .stroke(Color.accentColor, lineWidth: 2)
                                )
                            Text(emotion.name)
                                .font(.title3)
                                .fontWeight(.medium)
                                .foregroundColor(Color.accentColor)
                        }
                        .tag(index)
                    }
                }
                .tabViewStyle(.page(indexDisplayMode: .never))
                .frame(height: 260)
                .onChange(of: currentIndex) { newIndex, _ in
                    withAnimation(.spring()) {
                        selectedEmotion = emotions[newIndex]
                    }
                }
                .onAppear {
                    selectedEmotion = emotions[currentIndex]
                }

                // Page Control (Instagram-style dots)
                HStack(spacing: 8) {
                    ForEach(emotions.indices, id: \.self) { index in
                        Circle()
                            .fill(
                                index == currentIndex ? Color.accentColor : Color.gray.opacity(0.4)
                            )
                            .frame(
                                width: index == currentIndex ? 10 : 7,
                                height: index == currentIndex ? 10 : 7
                            )
                            .animation(.spring(), value: currentIndex)
                    }
                }

                Spacer()

                // Button
                Button {
                    if selectedEmotion != nil {
                        navigateToNext = true
                    }
                } label: {
                    Text("Lanjutkan")
                        .font(.headline)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(
                            RoundedRectangle(cornerRadius: 14)
                                .fill(selectedEmotion != nil ? Color.accentColor : Color.gray)
                        )
                        .padding(.horizontal, 24)
                }
                .disabled(selectedEmotion == nil)
                .padding(.bottom, 40)
            }
            .navigationDestination(isPresented: $navigateToNext) {
                // Replace with your actual next screen
                ThirdScreen()
            }
        }
    }
}

#Preview {
    SecondScreen()
}
