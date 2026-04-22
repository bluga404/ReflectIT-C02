//
//  journalHistoryDetail.swift
//  ReflectIt
//
//  Created by Walker Valentinus Simanjuntak on 23/04/26.
//

import SwiftUI

struct journalHistoryDetail: View {
    // 1. Terima data jurnal yang diklik
    let journal: journalModel
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                
                // HEADER: Tanggal & Emosi
                HStack {
                    VStack(alignment: .leading) {
                        Text(journal.date.formatted(date: .long, time: .omitted))
                            .font(.system(.headline, design: .serif))
                    }
                }
                .padding()
                .cornerRadius(15)

                // BAGIAN 1: Ayat & Lagu (Context)
                VStack(alignment: .leading, spacing: 12) {
                    Label("Pegangan Hari Ini", systemImage: "book.fill")
                        .font(.caption.bold())
                        .foregroundColor(Color.primaryTextColor)
                    
                    Text(journal.verseChapter)
                        .font(.system(.body, design: .rounded))
                        .fontWeight(.bold)
                        .padding(.leading, 4)
                    
                    Label(journal.songTitle, systemImage: "music.note")
                        .font(.caption.bold())
                        .foregroundColor(Color.primaryTextColor)
                }
                .padding(.horizontal)

                Divider()

                // BAGIAN 2: Isi Refleksi (BE-3 Data)
                Group {
                    DetailSection(title: "Ucapan Syukur", content: journal.gratitudeText)
                    DetailSection(title: "Refleksi Diri", content: journal.reflectionText)
                    DetailSection(title: "Koreksi Diri", content: journal.selfCorrectionText)
                    DetailSection(title: "Harapan & Doa", content: journal.hopeText)
                }
                .padding(.horizontal)
                
                Spacer()
            }
            .padding(.top)
        }
        .navigationTitle("Detail Refleksi")
        .navigationBarTitleDisplayMode(.inline)
        .background(Color.backgroundColor)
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

// 2. Perbaiki Preview
#Preview {
    NavigationStack {
        journalHistoryDetail(journal: journalModel(
            date: Date(),
            emotion: .senang,
            gratitudeText: "Bersyukur atas cuaca hari ini yang cerah.",
            reflectionText: "Merasa sangat tenang saat membaca ayat tadi.",
            selfCorrectionText: "Harus lebih sabar lagi menghadapi antrean.",
            hopeText: "Semoga besok bisa lebih produktif.",
            verseChapter: "Filipi 4:4",
            songTitle: "Haleluya, Pujilah"
        ))
    }
}
