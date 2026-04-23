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
    
    // State for user input
    @State private var gratitudeText: String = ""
    @State private var reflectionText: String = ""
    @State private var selfCorrectionText: String = ""
    @State private var hopeText: String = ""
    
    // State for verse and song
    @State private var savedVerseChapter: String = ""
    @State private var savedVerseDescription: String = ""
    @State private var savedSongTitle: String = ""
    
    @State private var journalHistory: [journalModel] = []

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
                if journalHistory.isEmpty {
                    Spacer()
                    Text("Belum ada refleksi, mari bicara pada-Nya")
                        .font(.body).italic()
                        .foregroundStyle(Color.secondaryTextColor)
                        .frame(maxWidth: 164)
                        .multilineTextAlignment(.center)
                    Spacer()
                } else {
                    // Tampilkan List History
                    ScrollView {
                        VStack(spacing: 16) {
                            ForEach(journalHistory) { journal in
                                NavigationLink(value: journal) {
                                    historyCard(journal: journal)
                                }
                                .buttonStyle(PlainButtonStyle())
                            }
                        }
                        .padding()
                    }
                }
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
                        ThirdScreen(path: $path, selectedEmotion: selectedEmotion, savedVerseDescription: $savedVerseDescription, savedVerseChapter: $savedVerseChapter, savedSongTitle: $savedSongTitle)
                    case "third screen 1":
                        ThirdScreen1(path: $path)
                    case "third screen 2":
                        ThirdScreen2(path: $path, text: $gratitudeText)
                    case "third screen 3":
                        ThirdScreen3(savedVerseDescription: $savedVerseDescription, savedVerseChapter: $savedVerseChapter,
                            path: $path, text: $reflectionText)
                    case "third screen 4":
                        ThirdScreen4(path: $path, text: $selfCorrectionText)
                    case "third screen 5":
                        ThirdScreen5(path: $path, text: $hopeText,
                             selectedEmotion: $selectedEmotion,
                             gratitudeText: $gratitudeText,
                             reflectionText: $reflectionText,
                             selfCorrectionText: $selfCorrectionText,
                             savedVerseChapter: $savedVerseChapter,
                             savedVerseDescription: $savedVerseDescription,
                             savedSongTitle: $savedSongTitle, history: $journalHistory
                        )
                    default:
                        EmptyView()
                    }
                }
            .navigationDestination(for: journalModel.self) { selectedJournal in
                if let index = journalHistory.firstIndex(where: { $0.id == selectedJournal.id }) {
                    journalHistoryDetail(journal: $journalHistory[index])
                }
            }
        }
    }
}

#Preview {
    FirstScreen()
}
