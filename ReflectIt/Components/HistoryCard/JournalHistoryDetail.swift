//
//  JournalHistoryDetail.swift
//  ReflectIt
//
//  Created by OpenAI Codex on 06/05/26.
//

import SwiftUI
import SwiftData

struct JournalHistoryDetail: View {
    private struct Snapshot {
        let gratitudeText: String
        let reflectionText: String
        let selfCorrectionText: String
        let hopeText: String
    }
    
    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var modelContext
    @Bindable var journal: JournalModel
    @State private var originalSnapshot: Snapshot
    @State private var showExitAlert = false
    
    init(journal: JournalModel) {
        self._journal = Bindable(wrappedValue: journal)
        self._originalSnapshot = State(
            initialValue: Snapshot(
                gratitudeText: journal.gratitudeText,
                reflectionText: journal.reflectionText,
                selfCorrectionText: journal.selfCorrectionText,
                hopeText: journal.hopeText
            )
        )
    }
    
    private var isChanged: Bool {
        journal.gratitudeText != originalSnapshot.gratitudeText ||
        journal.reflectionText != originalSnapshot.reflectionText ||
        journal.selfCorrectionText != originalSnapshot.selfCorrectionText ||
        journal.hopeText != originalSnapshot.hopeText
    }
    
    var body: some View {
        ZStack {
            Color.backgroundColor
                .ignoresSafeArea()
            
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
            .background(Color.backgroundColor)
            .onTapGesture {
                hideKeyboard()
            }
            .alert("Batalkan Perubahan?", isPresented: $showExitAlert) {
                Button("Buang", role: .destructive) {
                    discardChanges()
                    dismiss()
                }
                Button("Lanjutkan Edit", role: .cancel) {}
            } message: {
                Text("Kamu telah mengubah teks. Perubahan akan hilang jika kamu keluar sekarang.")
            }
        }
        .navigationTitle("Detail Refleksi")
        .navigationBarBackButtonHidden(true)
        .toolbar {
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
            }
            
            ToolbarItem(placement: .topBarTrailing) {
                Button {
                    try? modelContext.save()
                    dismiss()
                } label: {
                    Image(systemName: "checkmark")
                        .fontWeight(.bold)
                        .foregroundColor(isChanged ? Color.primaryTextColor : .gray)
                }
                .disabled(!isChanged)
            }
        }
    }
    
    private var headerSection: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(journal.date.formatted(date: .long, time: .omitted))
                .font(.title2)
                .fontWeight(.bold)
                .foregroundColor(.primaryTextColor)
            
            Text("Hari ini kamu merasa \(journal.emotionName)")
                .font(.subheadline)
                .foregroundColor(.secondaryTextColor)
        }
        .padding(.horizontal, 27)
    }
    
    private var contextSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Label("Ayat Pegangan", systemImage: "book.fill")
                .font(.body.bold())
                .foregroundColor(Color.verseTextColor)
            
            Text(journal.verseChapter.isEmpty ? "Ayat belum tersedia" : journal.verseChapter)
                .font(.body)
                .fontWeight(.bold)
                .padding(.leading, 4)
            
            Text(journal.verseDescription.isEmpty ? "Tidak ada deskripsi ayat." : journal.verseDescription)
                .font(.body)
                .padding(.leading, 4)
            
            Label(journal.songTitle.isEmpty ? "Lagu belum tersedia" : journal.songTitle, systemImage: "music.note")
                .font(.body.bold())
                .foregroundColor(Color.verseTextColor)
        }
        .padding(.horizontal, 27)
    }
    
    private var reflectionSection: some View {
        VStack(alignment: .leading, spacing: 20) {
            detailSection(title: "UCAPAN SYUKUR", text: $journal.gratitudeText)
            detailSection(title: "REFLEKSI DIRI", text: $journal.reflectionText)
            detailSection(title: "KOREKSI DIRI", text: $journal.selfCorrectionText)
            detailSection(title: "HARAPAN & DOA", text: $journal.hopeText)
        }
        .padding(.horizontal, 27)
    }
    
    @ViewBuilder
    private func detailSection(title: String, text: Binding<String>) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.caption)
                .fontWeight(.bold)
                .foregroundColor(.gray)
                .textCase(.uppercase)
            
            TextEditor(text: text)
                .tint(Color.primaryTextColor)
                .frame(minHeight: 110)
                .padding(10)
                .background(Color.white)
                .cornerRadius(10)
        }
    }
    
    private func discardChanges() {
        journal.gratitudeText = originalSnapshot.gratitudeText
        journal.reflectionText = originalSnapshot.reflectionText
        journal.selfCorrectionText = originalSnapshot.selfCorrectionText
        journal.hopeText = originalSnapshot.hopeText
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
