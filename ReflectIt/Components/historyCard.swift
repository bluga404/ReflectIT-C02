//
//  historyCard.swift
//  ReflectIt
//
//  Created by Walker Valentinus Simanjuntak on 23/04/26.
//

import SwiftUI

struct historyCard: View {
    // Terima data jurnal dari FirstScreen
    let journal: journalModel
    
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            // Bagian Atas: Tanggal dan Emosi
            HStack {
                Text(journal.date, style: .date)
                    .font(.title)
                    .fontWeight(.bold)
                    .foregroundColor(Color.primaryTextColor)
                
                Spacer()
            }
            
            // Bagian Tengah: Cuplikan Refleksi
            VStack(alignment: .leading, spacing: 4) {
                Text("Kamu merasa \(journal.emotion.rawValue)")
                    .font(.caption)
                    .fontWeight(.semibold)
                    .foregroundColor(.gray)
                
                Text(journal.reflectionText.isEmpty ? "Tidak ada refleksi..." : journal.reflectionText)
                    .font(.subheadline)
                    .lineLimit(2)
                    .foregroundColor(.secondaryTextColor)
            }
            
            Divider()
            
            // Bagian Bawah: Ayat yang menemani
            HStack(spacing: 5) {
                Image(systemName: "book.fill")
                    .font(.caption2)
                    .foregroundStyle(Color.verseTextColor)
                Text(journal.verseChapter)
                    .font(.caption)
                    .foregroundStyle(Color.verseTextColor)
            }
            .foregroundColor(Color.primaryTextColor)
        }
        .padding()
        .background(Color.white)
        .cornerRadius(16)
        .shadow(color: Color.black.opacity(0.05), radius: 8, x: 0, y: 4)
    }
}

// Update Preview agar tidak error
#Preview {
    historyCard(journal: journalModel(
        date: Date(),
        emotion: .senang,
        gratitudeText: "Syukur",
        reflectionText: "Hari ini belajar banyak hal baru.",
        selfCorrectionText: "Koreksi",
        hopeText: "Harapan",
        verseChapter: "Mazmur 23:1",
        verseDescription: "Mazmur 23:1",
        songTitle: "Lagu"
    ))
    .padding()
    .background(Color.gray.opacity(0.1))
}
