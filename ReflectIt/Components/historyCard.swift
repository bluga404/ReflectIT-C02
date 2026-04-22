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
                    .font(.caption)
                    .foregroundColor(Color.secondaryTextColor)
                
                Spacer()
                
                // Indikator Emosi
                Text(journal.emotion.rawValue.capitalized)
                    .font(.caption2)
                    .fontWeight(.bold)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(Color.primaryTextColor.opacity(0.1))
                    .foregroundColor(Color.primaryTextColor)
                    .cornerRadius(8)
            }
            
            // Bagian Tengah: Cuplikan Refleksi
            VStack(alignment: .leading, spacing: 4) {
                Text("Refleksi Hari Ini")
                    .font(.caption2)
                    .fontWeight(.semibold)
                    .foregroundColor(.gray)
                
                Text(journal.reflectionText.isEmpty ? "Tidak ada teks refleksi..." : journal.reflectionText)
                    .font(.subheadline)
                    .lineLimit(2) // Agar tidak kepanjangan di daftar
                    .foregroundColor(.primaryTextColor)
            }
            
            Divider()
            
            // Bagian Bawah: Ayat yang menemani
            HStack(spacing: 5) {
                Image(systemName: "book.fill")
                    .font(.caption2)
                Text(journal.verseChapter)
                    .font(.caption)
                    .italic()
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
        songTitle: "Lagu"
    ))
    .padding()
    .background(Color.gray.opacity(0.1))
}
