//
//  HomeScreen.swift
//  ReflectIt
//
//  Created by Walker Valentinus Simanjuntak on 28/04/26.
//

import SwiftUI
import SwiftData

struct HomeScreen: View {
    
    @State private var journalDraft = JournalClass()
    @State private var path = NavigationPath()
    @Environment(\.modelContext) private var modelContext
    @Query(sort: \JournalModel.date, order: .reverse) private var journalHistory: [JournalModel]
    
    var body: some View {
        // MARK: Navigation Stack
        NavigationStack(path: $path) {
            ZStack (alignment: .bottom) {
                Color.backgroundColor
                    .ignoresSafeArea()
                
                if journalHistory.isEmpty {
                    Text("ReflectiT")
                        .font(.largeTitle)
                        .padding(.top, 20)
                        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
                    
                    VStack {
                        Spacer()
                        Text("Belum ada refleksi,\nMari bicara pada-Nya")
                        Spacer()
                    }
                } else {
                    ScrollView {
                        VStack(alignment: .leading, spacing: 16) {
                            Text("ReflectiT")
                                .font(.largeTitle)
                                .padding(.top, 20)
                                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
                            
                            ForEach(journalHistory) { journal in
                                NavigationLink {
                                    JournalHistoryDetail(journal: journal)
                                } label: {
                                    HistoryCard(journal: journal)
                                }
                                .buttonStyle(.plain)
                            }
                        }
                        .padding(.horizontal, 27)
                        .padding(.bottom, 24)
                    }
                }
                
                PrimaryButton(text: "Tambah Refleksi", image: "plus") {
                    journalDraft = JournalClass()
                    path.append(AppRoute.EmotionScreen)
                }
                .padding(.horizontal, 27)
                .padding(.bottom, 10)
            }
            .navigationDestination(for: AppRoute.self){ route in
                    destinationView(for: route)
            }
        }
    }
    
    @ViewBuilder
    private func destinationView(for route: AppRoute) -> some View {
        switch route {
        case .EmotionScreen:
            EmotionScreen(path: $path, draft: journalDraft)
        case .VerseScreen:
            VerseScreen(path: $path, draft: journalDraft)
        case .ReflectionPhase1:
            ReflectionPhase1(path: $path, draft: journalDraft)
        case .ReflectionPhase2:
            ReflectionPhase2(path: $path, draft: journalDraft)
        case .ReflectionPhase3:
            ReflectionPhase3(path: $path, draft: journalDraft)
        case .ReflectionPhase4:
            ReflectionPhase4(path: $path, draft: journalDraft)
        case .ReflectionPhase5:
            ReflectionPhase5(
                path: $path,
                draft: journalDraft,
                onFinish: appendJournalToHistory
            )
        }
    }

    private func appendJournalToHistory() {
        let selectedEmotion = Emotion.emotionList.first { $0.name == journalDraft.emotionName } ?? Emotion.emotionList[0]

        let journal = JournalModel(
            date: journalDraft.date,
            emotionName: selectedEmotion.name,
            emotionEmoji: selectedEmotion.emoji,
            gratitudeText: journalDraft.gratitudeText,
            reflectionText: journalDraft.reflectionText,
            selfCorrectionText: journalDraft.selfCorrectionText,
            hopeText: journalDraft.hopeText,
            verseChapter: journalDraft.verseChapter,
            verseDescription: journalDraft.verseDescription,
            songTitle: journalDraft.songTitle
        )

        modelContext.insert(journal)
        try? modelContext.save()
    }
}

#Preview {
    HomeScreen()
}
