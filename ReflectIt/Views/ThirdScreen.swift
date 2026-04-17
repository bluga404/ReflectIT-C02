//
//  ThirdScreen.swift
//  ReflectIt
//
//  Created by Walker Valentinus Simanjuntak on 11/04/26.
//

import SwiftUI

struct ThirdScreen: View {
    @State private var showJournalingModal = false

    let emotion = "marah"
    let bibleVerse = "Mazmur 118:18"
    let bibleVerseContent = "\"Lebih baik berlindung pada TUHAN dari pada percaya kepada manusia.\""
    let songTitle = "Pelangi Kasihmu"

    var body: some View {
        ScrollView {
            // MARK: VStack Wraper - Start
            VStack (alignment: .center, spacing: 20) {
                // MARK: VStack Text - Start
                VStack (alignment: .center, spacing:4) {
                    Text("Janji-Nya Untukmu")
                        .font(.system(.largeTitle,
                                      design: .rounded))
                        .fontWeight(.bold)
                    Text("Berikut ayat Alkitab dan lagu rohani yang mungkin relate dengan perasaanmu sekarang!")
                        .font(.subheadline)
                        .italic()
                        .foregroundColor(.secondary)
                        .multilineTextAlignment(.center)
                }
                .padding(.top, 20)
                
                // MARK: VStack Text - End
                
                // MARK: Verse, Song, Journal - Start
                VStack (spacing: 30) {
                    // MARK: - Bible Verse Card
                    VStack(alignment: .leading, spacing: 12) {
                        HStack(spacing: 8) {
                            Image(systemName: "book.closed.fill")
                                .foregroundColor(.black)
                            Text("Firman Tuhan")
                                .font(.headline)
                                .foregroundColor(.black)
                        }

                        Text(bibleVerseContent)
                            .font(.body)
                            .italic()
                            .foregroundColor(.primary)
                            .multilineTextAlignment(.leading)
                            .fixedSize(horizontal: false, vertical: true)

                        Text("— \(bibleVerse)")
                            .font(.footnote)
                            .fontWeight(.semibold)
                            .foregroundColor(.black.opacity(0.8))
                    }
                    .padding(20)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(
                        RoundedRectangle(cornerRadius: 16)
                            .fill(Color.accentColor.opacity(0.08))
                    )
                    .overlay(
                        RoundedRectangle(cornerRadius: 16)
                            .stroke(Color.black.opacity(0.2), lineWidth: 1)
                    )
                    .padding(.horizontal, 20)
                    
                    // MARK: - Song Card
                    VStack(alignment: .leading, spacing: 12) {
//                        HStack(spacing: 8) {
//                            Image(systemName: "music.note")
//                                .foregroundColor(.black)
//                            Text("Lagu Untukmu")
//                                .font(.headline)
//                                .foregroundColor(.black)
//                        }

                        HStack(spacing: 14) {
                            ZStack {
                                Circle()
                                    .fill(Color.accentColor.opacity(0.4))
                                    .frame(width: 52, height: 52)
                                Image(systemName: "music.quarternote.3")
                                    .font(.title3)
                                    .foregroundColor(.black)
                            }

                            VStack(alignment: .leading, spacing: 4) {
                                Text(songTitle)
                                    .font(.title3)
                                    .fontWeight(.semibold)
                                    .foregroundColor(.primary)
                                Text("Sebuah lagu untuk menemanimu")
                                    .font(.caption)
                                    .foregroundColor(.secondary)
                            }

                            Spacer()
                        }
                    }
                    .padding(20)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(
                        RoundedRectangle(cornerRadius: 16)
                            .fill(Color.accentColor.opacity(0.06))
                    )
                    .overlay(
                        RoundedRectangle(cornerRadius: 16)
                            .stroke(Color.black.opacity(0.2), lineWidth: 1)
                    )
                    .padding(.horizontal, 20)
                    
                    // MARK: - Journaling Card
                    Button(action: {
                        showJournalingModal = true
                    }) {
                        VStack(alignment: .leading, spacing: 12) {
                            HStack(spacing: 8) {
                                Image(systemName: "pencil.and.list.clipboard")
                                    .foregroundColor(.black)
                                Text("Jurnal Refleksi")
                                    .font(.headline)
                                    .foregroundColor(.black)
                            }

                            Text(
                                "Luangkan waktu sejenak untuk hadir di hadapan Tuhan dan tuangkan hatimu dalam sebuah doa."
                            )
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                            .multilineTextAlignment(.leading)
                            .fixedSize(horizontal: false, vertical: true)

                            HStack {
                                Spacer()
                                Label("Mulai Menulis", systemImage: "square.and.pencil")
                                    .font(.subheadline)
                                    .fontWeight(.semibold)
                                    .foregroundColor(.white)
                                    .padding(.horizontal, 20)
                                    .padding(.vertical, 10)
                                    .background(Color.teal)
                                    .clipShape(Capsule())
                                Spacer()
                            }
                            .padding(.top, 4)
                        }
                        .padding(20)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(
                            RoundedRectangle(cornerRadius: 16)
                                .fill(Color.accentColor.opacity(0.07))
                        )
                        .overlay(
                            RoundedRectangle(cornerRadius: 16)
                                .stroke(Color.black.opacity(0.2), lineWidth: 1)
                        )
                    }
                    .padding(.horizontal, 20)
                    .padding(.bottom, 32)
                    .sheet(isPresented: $showJournalingModal) {
                        JournalingModalView()
                    }
                }
                // MARK: Verse, Song, Journal - End
            }
            .padding()
            // MARK: VStack Wraper - End
        }
    }
}

#Preview {
    ThirdScreen()
}
