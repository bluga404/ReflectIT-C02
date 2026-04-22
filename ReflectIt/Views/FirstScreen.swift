//
//  FirstScreen.swift
//  ReflectIt
//
//  Created by Walker Valentinus Simanjuntak on 11/04/26.
//

import SwiftUI

// MARK: - FirstScreen

struct FirstScreen: View {
    
    @State private var path = NavigationPath()
    @State private var selectedEmotion: EmotionCategory = .senang

    // MARK: - Body
    var body: some View {

        // MARK: Navigation Stack
        NavigationStack(path: $path) {
            VStack {

                // Top spacing to clear the status bar area.
                Spacer()
                    .frame(height: 20)

                // MARK: Title
                VStack(alignment: .leading) {
                    Text("ReflectIT")
                        .font(.system(.largeTitle, design: .serif))
                        .fontWeight(.bold)
                        .foregroundStyle(Color.primaryTextColor)
                        .frame(maxWidth: .infinity, alignment: .center)
                }
                
                // MARK: History
                Spacer()
                Text("Belum ada refleksi, mari bicara pada-Nya")
                    .font(.body)
                    .italic()
                    .foregroundStyle(Color.secondaryTextColor)
                    .frame(maxWidth: 164, alignment: .center)
                    .multilineTextAlignment(.center)
                Spacer()
                

                // MARK: Add Reflection Button
                HStack {
                    Spacer()
                    Button {
                        path.append("second screen")
                    } label: {
                        HStack {
                            // Plus
                            Image(systemName: "plus")
                                .foregroundColor(.white)
                                .font(.body.bold())
                            // Text
                            Text("Tambah refleksi")
                                .font(.body.bold())
                                .foregroundColor(.white)
                        }
                        .frame(width: 330, height: 56)
                        .background(Color.primaryTextColor.gradient)
                        .cornerRadius(30)
                    }
                    Spacer()
                }
                .padding(.bottom, 5)

            }
            .padding(.horizontal)
            .background(Color.backgroundColor)
            
            .navigationDestination(for: String.self) { value in
                    switch value {
                    case "second screen":
                        SecondScreen(path: $path, selectedCategory: $selectedEmotion)
                    case "third screen":
                        ThirdScreen(path: $path, selectedEmotion: selectedEmotion)
                    case "third screen 1":
                        ThirdScreen1(path: $path)
                    case "third screen 2":
                        ThirdScreen2(path: $path)
                    case "third screen 3":
                        ThirdScreen3(path: $path)
                    case "third screen 4":
                        ThirdScreen4(path: $path)
                    case "third screen 5":
                        ThirdScreen5(path: $path)
                    default:
                        EmptyView()
                    }
                }
        }
    }
}

#Preview {
    FirstScreen()
}
