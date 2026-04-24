//
//  journalHistoryDetail.swift
//  ReflectIt
//
//  Created by Walker Valentinus Simanjuntak on 23/04/26.
//

import SwiftUI

struct journalHistoryDetail: View {
    // 1. Terima data jurnal yang diklik
    @Binding var journal: journalModel
    @Environment(\.dismiss) var dismiss
    
    @State private var draftJournal: journalModel
    @State private var showExitAlert = false
    
    init(journal: Binding<journalModel>) {
        self._journal = journal
        self._draftJournal = State(initialValue: journal.wrappedValue)
    }
    
    var isChanged: Bool {
        draftJournal.gratitudeText != journal.gratitudeText ||
        draftJournal.reflectionText != journal.reflectionText ||
        draftJournal.selfCorrectionText != journal.selfCorrectionText ||
        draftJournal.hopeText != journal.hopeText
    }
    
    var body: some View {
        ZStack {
            Color.backgroundColor
                .ignoresSafeArea()
            
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    
                    // HEADER: Tanggal & Emosi
                    HStack {
                        VStack(alignment: .leading, spacing: 10) {
                            Text(journal.date.formatted(date: .long, time: .omitted))
                                .font(.system(.headline))
                            Text("Hari ini kamu merasa \(journal.emotion.rawValue)")
                        }
                    }
                    .padding(.leading)

                    // BAGIAN 1: Ayat & Lagu (Context)
                    VStack(alignment: .leading, spacing: 12) {
                        Label("Ayat Pegangan", systemImage: "book.fill")
                            .font(.body.bold())
                            .foregroundColor(Color.verseTextColor)
                        
                        Text(journal.verseChapter)
                            .font(.system(.body, design: .rounded))
                            .fontWeight(.bold)
                            .padding(.leading, 4)
                        
                        Text(journal.verseDescription)
                            .font(.system(.body, design: .rounded))
                            .padding(.leading, 4)
                        
                        Label(journal.songTitle, systemImage: "music.note")
                            .font(.body.bold())
                            .foregroundColor(Color.verseTextColor)
                    }
                    .padding(.horizontal)

                    Divider()

                    // BAGIAN 2: Isi Refleksi (BE-3 Data)
                    VStack(alignment: .leading, spacing: 20) {
                        VStack(alignment: .leading, spacing: 8) {
                            Text("UCAPAN SYUKUR").font(.caption).bold().foregroundColor(.gray)
                            TextEditor(text: $draftJournal.gratitudeText)
                                .tint(Color.primaryTextColor)
                                .frame(minHeight: 80)
                                .cornerRadius(10)
                        }
                        
                        VStack(alignment: .leading, spacing: 8) {
                            Text("REFLEKSI DIRI").font(.caption).bold().foregroundColor(.gray)
                            TextEditor(text: $draftJournal.reflectionText)
                                .tint(Color.primaryTextColor)
                                .frame(minHeight: 80)
                                .cornerRadius(10)
                        }
                        
                        VStack(alignment: .leading, spacing: 8) {
                            Text("KOREKSI DIRI").font(.caption).bold().foregroundColor(.gray)
                            TextEditor(text: $draftJournal.selfCorrectionText)
                                .tint(Color.primaryTextColor)
                                .frame(minHeight: 80)
                                .cornerRadius(10)
                        }
                        
                        VStack(alignment: .leading, spacing: 8) {
                            Text("HARAPAN & DOA").font(.caption).bold().foregroundColor(.gray)
                            TextEditor(text: $draftJournal.hopeText)
                                .tint(Color.primaryTextColor)
                                .frame(minHeight: 80)
                                .cornerRadius(10)
                        }
                    }
                    .padding(.horizontal)
                    
                    Spacer()
                }
            }
            .scrollContentBackground(.hidden)
            .navigationTitle("Detail Refleksi")
            .navigationBarTitleDisplayMode(.inline)
            .navigationBarBackButtonHidden(true)
            .background(Color.backgroundColor)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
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
                
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        journal = draftJournal
                        dismiss()
                    } label: {
                        Image(systemName: "checkmark")
                            .fontWeight(.bold)
                            .foregroundColor(isChanged ? Color.primaryTextColor : .gray)
                    }
                    .disabled(!isChanged)
                }
            }
            .onTapGesture {
                hideKeyboard()
            }
            
            // MARK: Alert
            .alert("Batalkan Perubahan?", isPresented: $showExitAlert) {
                Button("Buang", role: .destructive) { dismiss() }
                Button("Lanjutkan Edit", role: .cancel) { }
            } message: {
                Text("Kamu telah mengubah teks. Perubahan akan hilang jika kamu keluar sekarang.")
            }
        }
        
    }
}

// Komponen Kecil agar Kode Rapi
struct DetailSection: View {
    let title: String
    let content: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.caption)
                .fontWeight(.bold)
                .foregroundColor(.gray)
                .textCase(.uppercase)
            
            Text(content.isEmpty ? "Tidak ada catatan." : content)
                .font(.body)
                .lineSpacing(4)
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding(.bottom, 8)
    }
}

#Preview {
    NavigationStack {
        journalHistoryDetail(journal: .constant(journalModel(
            date: Date(),
            emotion: .senang,
            gratitudeText: "Bersyukur atas cuaca hari ini yang cerah.",
            reflectionText: "Merasa sangat tenang saat membaca ayat tadi.",
            selfCorrectionText: "Harus lebih sabar lagi menghadapi antrean.",
            hopeText: "Semoga besok bisa lebih produktif.",
            verseChapter: "Filipi 4:4",
            verseDescription: "Filipi 4:4",
            songTitle: "Haleluya, Pujilah"
        )))
    }
}
