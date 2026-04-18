//
//  JournalingView.swift
//  ReflectIt
//
//  Created by Walker Valentinus Simanjuntak on 14/04/26.
//

import SwiftUI

struct JournalingModalView: View {
    let emotion: String = "Senang"
    let bibleVerse: String = "Psalm 23:4"
    
    @Environment(\.dismiss) private var dismiss

    // Binding yang sudah kamu buat sebelumnya
    @Binding var thankfulText: String
    @Binding var reasonText: String
    @Binding var reminderText: String
    @Binding var actionText: String
    
    // Tambahkan closure ini untuk mengirim balik model yang sudah jadi
    var onSave: (JournalItem) -> Void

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
                                    .stroke(Color.secondaryButtonAndText.opacity(0.4), lineWidth: 1)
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
                                .stroke(Color.secondaryButtonAndText.opacity(0.4), lineWidth: 1)
                        )
                    }

                    Divider()

                    // Paragraph 4 - with fill-in (bible verse is static)
                    // GANTI dummy verse INI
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
                                .stroke(Color.secondaryButtonAndText.opacity(0.4), lineWidth: 1)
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
                                    .stroke(Color.secondaryButtonAndText.opacity(0.4), lineWidth: 1)
                            )
                    }
                }
                .padding(.horizontal, 20)
                .padding(.top, 16)
            }
            .navigationTitle("Jurnal Refleksi")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("X") {
                        // add function to alert user
                        dismiss()
                    }
                    .foregroundColor(.red)
                }
                ToolbarItem(placement: .topBarTrailing) {
                    Button("", systemImage: "checkmark") {
                        // add function to save
                        let newItem = JournalItem(
                            thankfulText: thankfulText,
                            reasonText: reasonText,
                            reminderText: reminderText,
                            actionText: actionText
                        )
                        
                        onSave(newItem)
                        
                        dismiss()
                    }
                }
            }
        }
    }
}

#Preview {
    JournalingModalView(
            thankfulText: .constant(""),
            reasonText: .constant(""),
            reminderText: .constant(""),
            actionText: .constant(""),
            onSave: { _ in
                // Kosongkan saja untuk kebutuhan preview
            }
        )
}
