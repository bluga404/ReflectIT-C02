//
//  JournalHistoryDetail.swift
//  ReflectIt
//
//  Created by OpenAI Codex on 06/05/26.
//

import SwiftUI
import SwiftData
import os

struct JournalHistoryDetail: View {
    
    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var modelContext
    let journal: JournalModel
    
    // Edits live here until the user taps ✓.
    // Writing straight into `journal` would let SwiftData auto-save them.
    @State private var gratitudeText: String
    @State private var reflectionText: String
    @State private var selfCorrectionText: String
    @State private var hopeText: String
    @State private var showExitAlert = false
    
    private let logger = Logger(subsystem: "ReflectIt", category: "JournalHistoryDetail")
    
    init(journal: JournalModel) {
        self.journal = journal
        _gratitudeText = State(initialValue: journal.gratitudeText)
        _reflectionText = State(initialValue: journal.reflectionText)
        _selfCorrectionText = State(initialValue: journal.selfCorrectionText)
        _hopeText = State(initialValue: journal.hopeText)
    }
    
    private var isChanged: Bool {
        gratitudeText != journal.gratitudeText ||
        reflectionText != journal.reflectionText ||
        selfCorrectionText != journal.selfCorrectionText ||
        hopeText != journal.hopeText
    }
    
    var body: some View {
        ZStack {
            ScreenBackground(tint: journal.emotionType?.gradientTint ?? Color.faceCalm.opacity(0.45))
            
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    headerSection
                    contextSection
                    Divider()
                    reflectionSection
                    Spacer(minLength: 16)
                }
                .padding(.vertical, 24)
            }
            .scrollContentBackground(.hidden)
            .onTapGesture {
                hideKeyboard()
            }
            .alert("Batalkan Perubahan?", isPresented: $showExitAlert) {
                Button("Buang", role: .destructive) {
                    dismiss()
                }
                Button("Lanjutkan Edit", role: .cancel) {}
            } message: {
                Text("Kamu telah mengubah teks. Perubahan akan hilang jika kamu keluar sekarang.")
            }
        }
        .navigationTitle("Detail Refleksi")
        .navigationBarTitleDisplayMode(.inline)
        .navigationBarBackButtonHidden(true)
        .toolbar {
            ToolbarItemGroup(placement: .keyboard) {
                Spacer()
                Button("Selesai") { hideKeyboard() }
            }
            
            ToolbarItem(placement: .topBarLeading) {
                Button {
                    if isChanged {
                        showExitAlert = true
                    } else {
                        dismiss()
                    }
                } label: {
                    Image(systemName: "xmark")
                        .foregroundColor(.red)
                }
                .accessibilityLabel("Tutup")
            }
            
            ToolbarItem(placement: .topBarTrailing) {
                Button {
                    saveChanges()
                    dismiss()
                } label: {
                    Image(systemName: "checkmark")
                        .fontWeight(.bold)
                        .foregroundColor(isChanged ? Color.primaryTextColor : .gray)
                }
                .accessibilityLabel("Simpan perubahan")
                .disabled(!isChanged)
            }
        }
    }
    
    /// Verse text without the citation line.
    private var verseText: String {
        guard !journal.verseDescription.isEmpty else { return "Tidak ada deskripsi ayat." }
        return journal.verseDescription.components(separatedBy: "\n\n").first ?? journal.verseDescription
    }
    
    /// Citation line saved after the verse, if there is one.
    private var verseCitation: String? {
        let parts = journal.verseDescription.components(separatedBy: "\n\n")
        return parts.count > 1 ? parts.dropFirst().joined(separator: "\n\n") : nil
    }
    
    private var headerSection: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(journal.date.formatted(date: .long, time: .omitted))
                .appText(.cardTitle)
                .foregroundColor(.primaryTextColor)
            
            Text("Hari ini kamu merasa \(journal.emotionName)")
                .appText(.label)
                .fontWeight(.regular)
                .foregroundColor(.secondaryTextColor)
        }
        .padding(.horizontal, 27)
    }
    
    private var contextSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Label("Ayat Pegangan", systemImage: "book.fill")
                .appText(.label)
                .foregroundColor(Color.verseTextColor)
            
            Text(journal.verseChapter.isEmpty ? "Ayat belum tersedia" : journal.verseChapter)
                .appText(.label)
                .foregroundColor(.secondaryTextColor)
                .padding(.leading, 4)
            
            // The saved text is "verse\n\ncitation". Show the citation as a small note.
            VStack(alignment: .leading, spacing: 6) {
                Text(verseText)
                    .appText(.scripture)
                    .foregroundColor(.secondaryTextColor)
                if let citation = verseCitation {
                    Text(citation)
                        .appText(.note)
                        .foregroundColor(.primaryTextColor)
                }
            }
            .padding(.leading, 4)
            
            if AppFeatures.showSong {
                Label(journal.songTitle.isEmpty ? "Lagu belum tersedia" : journal.songTitle, systemImage: "music.note")
                    .appText(.label)
                    .foregroundColor(Color.verseTextColor)
            }
        }
        .padding(.horizontal, 27)
    }
    
    private var reflectionSection: some View {
        VStack(alignment: .leading, spacing: 20) {
            detailSection(title: "Ucapan syukur", text: $gratitudeText)
            detailSection(title: "Refleksi diri", text: $reflectionText)
            detailSection(title: "Koreksi diri", text: $selfCorrectionText)
            detailSection(title: "Harapan & doa", text: $hopeText)
        }
        .padding(.horizontal, 27)
    }
    
    @ViewBuilder
    private func detailSection(title: String, text: Binding<String>) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .appText(.sectionLabel)
                .foregroundColor(.secondaryTextColor.opacity(0.75))
                .accessibilityAddTraits(.isHeader)
            
            TextEditor(text: text)
                .appText(.journal)
                .foregroundColor(.secondaryTextColor)
                .tint(Color.primaryTextColor)
                .frame(minHeight: 110)
                .padding(10)
                .background(Color.white)
                .cornerRadius(10)
        }
    }
    
    private func saveChanges() {
        journal.gratitudeText = gratitudeText
        journal.reflectionText = reflectionText
        journal.selfCorrectionText = selfCorrectionText
        journal.hopeText = hopeText
        do {
            try modelContext.save()
        } catch {
            logger.error("Failed to save journal edits: \(error.localizedDescription)")
        }
    }
}

#Preview {
    NavigationStack {
        JournalHistoryDetail(
            journal: JournalModel(
                date: Date(),
                emotionName: Emotion.emotionList[0].name,
                emotionEmoji: Emotion.emotionList[0].emoji,
                gratitudeText: "Bersyukur atas cuaca hari ini yang cerah.",
                reflectionText: "Merasa sangat tenang saat membaca ayat tadi.",
                selfCorrectionText: "Harus lebih sabar lagi menghadapi antrean.",
                hopeText: "Semoga besok bisa lebih produktif.",
                verseChapter: "Filipi 4:4",
                verseDescription: "Filipi 4:4",
                songTitle: "Haleluya, Pujilah"
            )
        )
    }
}
