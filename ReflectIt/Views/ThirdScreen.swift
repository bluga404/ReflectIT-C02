//
//  ThirdScreen.swift
//  ReflectIt
//
//  Created by Walker Valentinus Simanjuntak on 11/04/26.
//

import SwiftUI

struct ThirdScreen: View {
    @Environment(\.dismiss) private var dismiss
    
    @State private var showJournalingModal = false
    @State private var thankfulText = ""
    @State private var reasonText = ""
    @State private var reminderText = ""
    @State private var actionText = ""
    @State private var savedJournals: [JournalItem] = []
    
    let bibleVerse = "Mazmur 118:18"
    let bibleVerseContent = "\"Lebih baik berlindung pada TUHAN dari pada percaya kepada manusia.\""
    let songTitle = "Pelangi Kasihmu"

    var body: some View {
            ScrollView {
                // MARK: VStack Wraper - Start
                VStack (alignment: .center, spacing: 20) {
                    
                    // MARK: - Bible Verse Card
                    VStack(alignment: .leading, spacing: 12) {
                        HStack(spacing: 8) {
                            Image(systemName: "book.closed.fill")
                                .foregroundColor(.white)
                            Text("Firman Tuhan")
                                .font(.title2.bold())
                                .foregroundColor(.white)
                        }

                        Text(bibleVerseContent)
                            .font(.body)
                            .italic()
                            .foregroundColor(.white)
                            .multilineTextAlignment(.leading)
                            .fixedSize(horizontal: false, vertical: true)

                        Text("— \(bibleVerse)")
                            .font(.footnote)
                            .fontWeight(.semibold)
                            .foregroundColor(.white)
                    }
                    .padding(20)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(
                        RoundedRectangle(cornerRadius: 16)
                            .fill(Color.primaryButtonAndText.opacity(0.8))
                    )
                    .overlay(
                        RoundedRectangle(cornerRadius: 16)
                            .stroke(Color.white.opacity(0.9), lineWidth: 1)
                    )
                    .padding(.horizontal, 20)
                    
                    
                    // MARK: - Song Card
                    VStack(alignment: .leading, spacing: 12) {
                        HStack(spacing: 8) {
                            Image(systemName: "music.note")
                                .foregroundColor(.white)
                            Text("Lagu Untukmu")
                                .font(.title2.bold())
                                .foregroundColor(.white)
                        }

                        Text(songTitle)
                            .font(.body)
                            .foregroundColor(.white)
                    }
                    .padding(20)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(
                        RoundedRectangle(cornerRadius: 16)
                            .fill(Color.primaryButtonAndText.opacity(0.8))
                    )
                    .overlay(
                        RoundedRectangle(cornerRadius: 16)
                            .stroke(Color.white.opacity(0.9), lineWidth: 1)
                    )
                    .padding(.horizontal, 20)
                    
                    // MARK: - Journaling Card
                    Button(action: {
                        showJournalingModal = true
                    }) {
                        VStack(alignment: .leading, spacing: 12) {
                            HStack(spacing: 8) {
                                Image(systemName: "pencil.and.list.clipboard")
                                    .foregroundColor(.white)
                                Text("Jurnal Refleksi")
                                    .font(.title2.bold())
                                    .foregroundColor(.white)
                                
                                Spacer()
                                
                                Image(systemName: "chevron.right")
                                    .font(.body)
                                    .foregroundColor(.white)
                                    .fontWeight(.bold)
                            }
                            
                            Text(
                                "Luangkan waktu sejenak untuk berdoa pada Tuhan dan tuangkan perasaanmu dalam sebuah refleksi rohani."
                            )
                            .font(.body)
                            .foregroundColor(.white)
                            .multilineTextAlignment(.leading)
                            .fixedSize(horizontal: false, vertical: true)
                        }
                        .padding(20)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(
                            RoundedRectangle(cornerRadius: 16)
                                .fill(Color.primaryButtonAndText)
                        )
                        .overlay(
                            RoundedRectangle(cornerRadius: 16)
                                .stroke(Color.white, lineWidth: 2)
                        )
                    }
                    .padding(.horizontal, 20)
                    .sheet(isPresented: $showJournalingModal) {
                        JournalingModalView(
                            thankfulText: $thankfulText, reasonText: $reasonText, reminderText: $reminderText, actionText: $actionText, onSave: { newItem in
                                // 1. Tangkap objek JournalItem yang baru dibuat
                                print("Data ditangkap: \(newItem.thankfulText)")
                                
                                // 2. Kamu bisa simpan ke array atau proses untuk dataset AI
                                // savedJournals.append(newItem)
                            }
                        )
                    }
                    
                    // MARK: - TOMBOL SELESAI (KE FIRST SCREEN)
                    Button(action: {
                        dismiss()
                    }) {
                        Text("Selesai & Kembali")
                            .font(.headline)
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 16)
                            .background(Color.primaryButtonAndText) // Latar putih agar beda dengan card
                            .clipShape(RoundedRectangle(cornerRadius: 16))
                            .overlay(
                                RoundedRectangle(cornerRadius: 16)
                                    .stroke(Color.white, lineWidth: 2)
                            )
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 10) // Memberi jarak sedikit dari card atasnya
                    
                }
                .padding()
                // MARK: VStack Wraper - End
            }
    }
}

#Preview {
    ThirdScreen()
}
