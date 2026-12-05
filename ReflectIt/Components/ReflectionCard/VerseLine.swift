//
//  VerseLine.swift
//  ReflectIT
//
//  One small line under the Refleksi prompt (DECISIONS.md, 18):
//  the verse reference and its first words. Tap to read the whole verse.
//

import SwiftUI

struct VerseLine: View {
    let verse: Verse
    @State private var showFull = false

    /// First few words, for example "Sebab jika kita hidup…".
    private var preview: String {
        // Some verses start with a verse number, for example "2 Di rumah…". Skip it.
        let text = verse.verseContent.replacingOccurrences(
            of: #"^\s*(\(?\d+(-\d+)?\)?\s*)+"#, with: "", options: .regularExpression)
        let words = text.split(separator: " ")
        guard words.count > 3 else { return text }
        return words.prefix(3).joined(separator: " ") + "…"
    }


    private var icon: some View {
        Image(systemName: "book.closed.fill")
            .foregroundColor(.primaryTextColor)
            .accessibilityHidden(true)
    }

    private var reference: some View {
        Text(verse.verseChapter)
            .appText(.label)
            .foregroundColor(.primaryTextColor)
    }

    private var previewText: some View {
        Text(preview)
            .appText(.journalSmall)
            .foregroundColor(.secondaryTextColor)
    }

    private var chevron: some View {
        Image(systemName: "chevron.up")
            .font(.caption)
            .foregroundColor(.primaryTextColor)
            .accessibilityHidden(true)
    }

    var body: some View {
        Button { showFull = true } label: {
            // One row if it fits. At large text sizes it stacks instead of overflowing.
            ViewThatFits(in: .horizontal) {
                HStack(spacing: 8) {
                    icon
                    reference.fixedSize()
                    previewText.lineLimit(1)
                    Spacer(minLength: 0)
                    chevron
                }

                HStack(alignment: .top, spacing: 8) {
                    icon
                    VStack(alignment: .leading, spacing: 2) {
                        reference
                        previewText.lineLimit(2)
                    }
                    Spacer(minLength: 0)
                    chevron
                }
                .padding(.vertical, 8)
            }
            .padding(.horizontal, 14)
            .frame(maxWidth: .infinity, minHeight: 44, alignment: .leading)
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color.tertiaryTextColor.opacity(0.9))
            )
        }
        .buttonStyle(.plain)
        .accessibilityLabel("Ayat \(verse.verseChapter)")
        .accessibilityHint("Ketuk untuk membaca ayat lengkap")
        .sheet(isPresented: $showFull) {
            VerseSheet(verse: verse)
                .presentationDetents([.medium, .large])
        }
    }
}

private struct VerseSheet: View {
    let verse: Verse
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                Text(verse.verseContent)
                    .appText(.scripture)
                    .foregroundColor(.secondaryTextColor)

                Label(verse.verseChapter, systemImage: "book.closed.fill")
                    .appText(.label)
                    .foregroundColor(.primaryTextColor)

                Text(verse.citation)
                    .appText(.note)
                    .foregroundColor(.primaryTextColor)

                PrimaryButton(text: "Tutup") { dismiss() }
                    .padding(.top, 8)
            }
            .padding(Layout.margin)
        }
        .background(Color.backgroundColor)
    }
}
