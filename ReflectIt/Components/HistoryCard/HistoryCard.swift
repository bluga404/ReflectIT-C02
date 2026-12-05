//
//  HistoryCard.swift
//  ReflectIt
//
//  Created by OpenAI Codex on 06/05/26.
//

import SwiftUI

struct HistoryCard: View {
    let journal: JournalModel
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(alignment: .top) {
                VStack(alignment: .leading, spacing: 4) {
                    Text(journal.date, format: .dateTime.day().month().year())
                        .font(.title3)
                        .fontWeight(.bold)
                        .foregroundColor(.primaryTextColor)
                    
                    Text("Kamu merasa \(journal.emotionName)")
                        .font(.caption)
                        .fontWeight(.semibold)
                        .foregroundColor(.secondaryTextColor.opacity(0.7))
                }
                
                Spacer()
                
                Text(journal.emotionEmoji)
                    .font(.title2)
            }
            
            Text(journal.reflectionText.isEmpty ? "Tidak ada refleksi..." : journal.reflectionText)
                .font(.subheadline)
                .foregroundColor(.secondaryTextColor)
                .lineLimit(2)
                .multilineTextAlignment(.leading)
            
            Divider()
                .overlay(Color.primaryTextColor.opacity(0.12))
            
            HStack(spacing: 6) {
                Image(systemName: "book.fill")
                    .font(.caption2)
                    .foregroundStyle(Color.verseTextColor)
                
                Text(journal.verseChapter.isEmpty ? "Ayat belum tersedia" : journal.verseChapter)
                    .font(.caption)
                    .foregroundStyle(Color.verseTextColor)
            }
        }
        .accessibilityElement(children: .combine)
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 18)
                .fill(Color.white)
        )
        .overlay(
            RoundedRectangle(cornerRadius: 18)
                .stroke(Color.primaryTextColor.opacity(0.08), lineWidth: 1)
        )
        .shadow(color: Color.black.opacity(0.05), radius: 8, x: 0, y: 4)
    }
}

#Preview {
    HistoryCard(
        journal: JournalModel(
            date: Date(),
            emotionName: Emotion.emotionList[0].name,
            emotionEmoji: Emotion.emotionList[0].emoji,
            gratitudeText: "Syukur",
            reflectionText: "Hari ini belajar banyak hal baru.",
            selfCorrectionText: "Koreksi",
            hopeText: "Harapan",
            verseChapter: "Mazmur 23:1",
            verseDescription: "Mazmur 23:1",
            songTitle: "Lagu"
        )
    )
    .padding()
    .background(Color.gray.opacity(0.1))
}
