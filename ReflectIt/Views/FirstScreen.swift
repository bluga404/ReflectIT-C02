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
    
    @State private var draft = JournalDraft()
    
    @State private var journalHistory: [journalModel] = []

    // MARK: - Body
    var body: some View {

        // MARK: Navigation Stack
        NavigationStack(path: $path) {
            ZStack (alignment: .bottom) {
                Color.backgroundColor
                    .ignoresSafeArea()
                
                VStack {
                    // MARK: History
                    if journalHistory.isEmpty {
                        // MARK: Title
                        VStack(alignment: .leading) {
                            Text("ReflectIT")
                                .font(.system(.largeTitle, design: .serif))
                                .fontWeight(.bold)
                                .foregroundStyle(Color.primaryTextColor)
                                .frame(maxWidth: .infinity, alignment: .center)
                        }
                        
                        Spacer()
                        Text("Belum ada refleksi, mari bicara pada-Nya")
                            .font(.body).italic()
                            .foregroundStyle(Color.secondaryTextColor)
                            .frame(maxWidth: 164)
                            .multilineTextAlignment(.center)
                        Spacer()
                    } else {
                        // List History
                        ScrollView {
                            VStack(spacing: 16) {
                                
                                Text("ReflectIT")
                                    .font(.system(.largeTitle, design: .serif))
                                    .fontWeight(.bold)
                                    .foregroundStyle(Color.primaryTextColor)
                                    .frame(maxWidth: .infinity, alignment: .center)
                                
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
                }
                // MARK: Add Reflection Button
                Button {
                        path.append("second screen")
                    } label: {
                        HStack {
                            Image(systemName: "plus")
                                .font(.body.bold())
                            Text("Tambah refleksi")
                                .font(.body.bold())
                        }
                        .foregroundColor(.white)
                        .frame(width: 330, height: 56)
                        .background(Color.primaryTextColor.gradient)
                        .cornerRadius(30)
                        .shadow(color: .black.opacity(0.15), radius: 10, x: 0, y: 5)
                    }
                    .padding(.bottom, 20)
                }
                .navigationDestination(for: String.self) { value in
                    switch value {
                    case "second screen":
                        SecondScreen(path: $path, selectedCategory: $draft.selectedEmotion)
                        
                    case "third screen":
                        ThirdScreen(path: $path, draft: $draft)
                        
                    case "third screen 1":
                        ThirdScreen1(path: $path)
                        
                    case "third screen 2":
                        ThirdScreen2(path: $path, draft: $draft)
                        
                    case "third screen 3":
                        ThirdScreen3(path: $path, draft: $draft)
                        
                    case "third screen 4":
                        ThirdScreen4(path: $path, draft: $draft)
                        
                    case "third screen 5":
                        ThirdScreen5(path: $path, draft: $draft,
                                    history: $journalHistory)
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
