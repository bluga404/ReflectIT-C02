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
            VStack(spacing: 24) {

                // MARK: - Header
                VStack(spacing: 6) {
                    Text("Refleksi Harianmu")
                        .font(.title2)
                        .fontWeight(.bold)
                        .foregroundColor(.primary)
                    Text("Berdasarkan emosi yang kamu rasakan")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
                .padding(.top, 24)

                // MARK: - Bible Verse Card
                VStack(alignment: .leading, spacing: 12) {
                    HStack(spacing: 8) {
                        Image(systemName: "book.closed.fill")
                            .foregroundColor(.indigo)
                        Text("Firman Tuhan")
                            .font(.headline)
                            .foregroundColor(.indigo)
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
                        .foregroundColor(.indigo.opacity(0.8))
                }
                .padding(20)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(
                    RoundedRectangle(cornerRadius: 16)
                        .fill(Color.indigo.opacity(0.08))
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 16)
                        .stroke(Color.indigo.opacity(0.2), lineWidth: 1)
                )
                .padding(.horizontal, 20)

                // MARK: - Song Card
                VStack(alignment: .leading, spacing: 12) {
                    HStack(spacing: 8) {
                        Image(systemName: "music.note")
                            .foregroundColor(.pink)
                        Text("Lagu Untukmu")
                            .font(.headline)
                            .foregroundColor(.pink)
                    }

                    HStack(spacing: 14) {
                        ZStack {
                            Circle()
                                .fill(Color.pink.opacity(0.15))
                                .frame(width: 52, height: 52)
                            Image(systemName: "music.quarternote.3")
                                .font(.title3)
                                .foregroundColor(.pink)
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
                        .fill(Color.pink.opacity(0.06))
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 16)
                        .stroke(Color.pink.opacity(0.2), lineWidth: 1)
                )
                .padding(.horizontal, 20)

                // MARK: - Journaling Card
                Button(action: {
                    showJournalingModal = true
                }) {
                    VStack(alignment: .leading, spacing: 12) {
                        HStack(spacing: 8) {
                            Image(systemName: "pencil.and.list.clipboard")
                                .foregroundColor(.teal)
                            Text("Jurnal Refleksi")
                                .font(.headline)
                                .foregroundColor(.teal)
                            Spacer()
                            Image(systemName: "chevron.right")
                                .font(.subheadline)
                                .foregroundColor(.teal.opacity(0.6))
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
                            .fill(Color.teal.opacity(0.07))
                    )
                    .overlay(
                        RoundedRectangle(cornerRadius: 16)
                            .stroke(Color.teal.opacity(0.2), lineWidth: 1)
                    )
                }
                .padding(.horizontal, 20)
                .padding(.bottom, 32)
            }
        }
        .background(Color(.systemGroupedBackground).ignoresSafeArea())
        .sheet(isPresented: $showJournalingModal) {
            JournalingModalView(emotion: emotion, bibleVerse: bibleVerse)
        }
    }
}

// MARK: - Journaling Modal
struct JournalingModalView: View {
    let emotion: String
    let bibleVerse: String

    @Environment(\.dismiss) private var dismiss

    @State private var thankfulText: String = ""
    @State private var reasonText: String = ""
    @State private var reminderText: String = ""
    @State private var actionText: String = ""

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {

                    // Paragraph 1 - static
                    Group {
                        Text(
                            "Tuhan, saat ini aku mengambil waktu sejenak untuk hadir di hadapan-Mu dan menyadari penyertaan-Mu."
                        )
                        .font(.body)
                        .foregroundColor(.primary)
                    }

                    // Paragraph 2 - with fill-in
                    Group {
                        Text(
                            "Meskipun hatiku sedang berat, aku ingin tetap berterima kasih kepada-Mu karena hari ini Engkau telah ..."
                        )
                        .font(.body)
                        .foregroundColor(.primary)

                        TextField("aku bersyukur karena...", text: $thankfulText, axis: .vertical)
                            .lineLimit(3...6)
                            .padding(12)
                            .background(Color(.secondarySystemBackground))
                            .clipShape(RoundedRectangle(cornerRadius: 10))
                            .overlay(
                                RoundedRectangle(cornerRadius: 10)
                                    .stroke(Color.teal.opacity(0.4), lineWidth: 1)
                            )
                    }

                    Divider()

                    // Paragraph 3 - with fill-in (emotion is static)
                    Group {
                        Text(
                            "Namun, aku ingin jujur di hadapan-Mu, hari ini aku merasa **\(emotion)**, karena ..."
                        )
                        .font(.body)
                        .foregroundColor(.primary)

                        TextField(
                            "aku merasa demikian karena...", text: $reasonText, axis: .vertical
                        )
                        .lineLimit(3...6)
                        .padding(12)
                        .background(Color(.secondarySystemBackground))
                        .clipShape(RoundedRectangle(cornerRadius: 10))
                        .overlay(
                            RoundedRectangle(cornerRadius: 10)
                                .stroke(Color.teal.opacity(0.4), lineWidth: 1)
                        )
                    }

                    Divider()

                    // Paragraph 4 - with fill-in (bible verse is static)
                    Text("Melalui **\(bibleVerse)**, aku diingatkan untuk ...")
                        .font(.body)
                        .foregroundColor(.primary)

                    TextField("aku diingatkan untuk...", text: $reminderText, axis: .vertical)
                        .lineLimit(3...6)
                        .padding(12)
                        .background(Color(.secondarySystemBackground))
                        .clipShape(RoundedRectangle(cornerRadius: 10))
                        .overlay(
                            RoundedRectangle(cornerRadius: 10)
                                .stroke(Color.teal.opacity(0.4), lineWidth: 1)
                        )

                    Divider()

                    // Paragraph 5 - with fill-in
                    Group {
                        Text(
                            "Aku mengundang-Mu untuk menyertai langkahku setiap saat. Atas kejadian ini, aku ingin menjaga hatiku tetap teguh di dalam-Mu dengan melakukan …"
                        )
                        .font(.body)
                        .foregroundColor(.primary)

                        TextField("aku akan melakukan...", text: $actionText, axis: .vertical)
                            .lineLimit(3...6)
                            .padding(12)
                            .background(Color(.secondarySystemBackground))
                            .clipShape(RoundedRectangle(cornerRadius: 10))
                            .overlay(
                                RoundedRectangle(cornerRadius: 10)
                                    .stroke(Color.teal.opacity(0.4), lineWidth: 1)
                            )
                    }

                    // Submit Button
                    Button(action: {
                        dismiss()
                    }) {
                        Text("Simpan Refleksiku")
                            .font(.headline)
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 14)
                            .background(Color.teal)
                            .clipShape(RoundedRectangle(cornerRadius: 14))
                    }
                    .padding(.top, 8)
                    .padding(.bottom, 32)
                }
                .padding(.horizontal, 20)
                .padding(.top, 16)
            }
            .navigationTitle("Jurnal Refleksi")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("Tutup") {
                        dismiss()
                    }
                    .foregroundColor(.teal)
                }
            }
        }
    }
}

#Preview {
    ThirdScreen()
}
