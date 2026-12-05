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
                        .appText(.listTitle)
                        .foregroundColor(.primaryTextColor)
                    
                    Text("Kamu merasa \(journal.emotionName)")
                        .appText(.label)
                        .foregroundColor(.secondaryTextColor.opacity(0.75))
                }
                
                Spacer()
                
                // A small face in the feeling's color replaces the old emoji.
                MoodFace(
                    expression: journal.emotionType?.faceExpression ?? .neutral,
                    color: journal.emotionType?.faceColor ?? .faceCalm,
                    size: 38
                )
            }
            
            Text(journal.reflectionText.isEmpty ? "Tidak ada refleksi..." : journal.reflectionText)
                .appText(.journalSmall)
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
                    .appText(.note)
                    .foregroundStyle(Color.verseTextColor)
            }
        }
        .accessibilityElement(children: .combine)
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            ZStack {
                RoundedRectangle(cornerRadius: 18).fill(Color.white)
                // A soft tint of the feeling's color (DECISIONS.md, 26). Under 20 percent.
                RoundedRectangle(cornerRadius: 18)
                    .fill((journal.emotionType?.faceColor ?? .faceCalm).opacity(0.18))
            }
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
