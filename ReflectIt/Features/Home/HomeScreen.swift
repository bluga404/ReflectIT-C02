//
//  HomeScreen.swift
//  ReflectIt
//
//  Created by Walker Valentinus Simanjuntak on 28/04/26.
//

import SwiftUI
import SwiftData
import os

struct HomeScreen: View {
    
    // One draft for the whole app. Never replace it; call `reset()`.
    @State private var journalDraft = JournalClass()
    @State private var path = NavigationPath()
    @State private var journalToDelete: JournalModel?
    @Environment(\.modelContext) private var modelContext
    @Query(sort: \JournalModel.date, order: .reverse) private var journalHistory: [JournalModel]
    
    private let logger = Logger(subsystem: "ReflectIt", category: "HomeScreen")
    
    var body: some View {
        // MARK: Navigation Stack
        NavigationStack(path: $path) {
            ZStack (alignment: .bottom) {
                Color.backgroundColor
                    .ignoresSafeArea()
                
                if journalHistory.isEmpty {
                    Text("ReflectIT")
                        .font(.largeTitle)
                        .padding(.top, 20)
                        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
                    
                    VStack {
                        Spacer()
                        Text("Belum ada refleksi,\nMari bicara pada-Nya")
                            .multilineTextAlignment(.center)
                        Spacer()
                    }
                } else {
                    ScrollView {
                        VStack(alignment: .leading, spacing: 16) {
                            Text("ReflectIT")
                                .font(.largeTitle)
                                .padding(.top, 20)
                                .frame(maxWidth: .infinity, alignment: .top)
                            
                            ForEach(journalHistory) { journal in
                                NavigationLink {
                                    JournalHistoryDetail(journal: journal)
                                } label: {
                                    HistoryCard(journal: journal)
                                }
                                .buttonStyle(.plain)
                                .contextMenu {
                                    Button("Hapus Refleksi", systemImage: "trash", role: .destructive) {
                                        journalToDelete = journal
                                    }
                                }
                            }
                        }
                        .padding(.horizontal, 27)
                        .padding(.bottom, 120)
                    }
                }
                
                VStack(spacing: 12) {
                    PrivacyPolicyLink()
                    
                    PrimaryButton(text: "Tambah Refleksi", image: "plus") {
                        journalDraft.reset()
                        path.append(AppRoute.EmotionScreen)
                    }
                }
                .padding(.horizontal, 27)
                .padding(.bottom, 10)
            }
            .navigationDestination(for: AppRoute.self) { route in
                destinationView(for: route)
            }

            .alert(
                "Hapus Refleksi?",
                isPresented: Binding(
                    get: { journalToDelete != nil },
                    set: { if !$0 { journalToDelete = nil } }
                )
            ) {
                Button("Hapus", role: .destructive) {
                    if let journal = journalToDelete {
                        deleteJournal(journal)
                    }
                }
                Button("Batal", role: .cancel) {}
            } message: {
                Text("Refleksi ini akan dihapus dan tidak bisa dikembalikan.")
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
            ReflectionWriteScreen(config: .gratitude, draft: journalDraft) {
                path.append(AppRoute.ReflectionPhase3)
            }
        case .ReflectionPhase3:
            ReflectionWriteScreen(config: .reflection, draft: journalDraft) {
                path.append(AppRoute.ReflectionPhase4)
            }
        case .ReflectionPhase4:
            ReflectionWriteScreen(config: .confession, draft: journalDraft) {
                path.append(AppRoute.ReflectionPhase5)
            }
        case .ReflectionPhase5:
            ReflectionWriteScreen(config: .hope, draft: journalDraft) {
                appendJournalToHistory()
                path = NavigationPath()
            }
        }
    }

    private func appendJournalToHistory() {
        let selectedEmotion = journalDraft.selectedEmotion ?? Emotion.emotionList[0]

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
        save()
    }
    
    private func deleteJournal(_ journal: JournalModel) {
        modelContext.delete(journal)
        save()
        journalToDelete = nil
    }
    
    private func save() {
        do {
            try modelContext.save()
        } catch {
            logger.error("Failed to save journal: \(error.localizedDescription)")
        }
    }
}

#Preview {
    HomeScreen()
        .modelContainer(for: JournalModel.self, inMemory: true)
}
