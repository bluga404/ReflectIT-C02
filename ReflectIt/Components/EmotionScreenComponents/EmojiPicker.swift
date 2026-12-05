//
//  EmojiPicker.swift
//  ReflectIT
//
//  Pick one emotion. Shows 2x2 cards normally, and one card per row
//  when the user's text size is set to an accessibility size.
//

import SwiftUI

struct EmojiPicker: View {
    let draft: JournalClass
    @Environment(\.dynamicTypeSize) private var typeSize
    
    private let emotions = Emotion.emotionList
    private let columns = [
        GridItem(.flexible(), spacing: 14),
        GridItem(.flexible(), spacing: 14)
    ]
    
    var body: some View {
        Group {
            if typeSize.isAccessibilitySize {
                VStack(spacing: 12) {
                    ForEach(emotions, id: \.id) { emotion in
                        EmojiRow(emotion: emotion, draft: draft)
                    }
                }
            } else {
                LazyVGrid(columns: columns, spacing: 14) {
                    ForEach(emotions, id: \.id) { emotion in
                        EmojiCard(emotion: emotion, draft: draft)
                    }
                }
            }
        }
        .sensoryFeedback(.selection, trigger: draft.emotionName)
        .accessibilityElement(children: .contain)
    }
}

/// Card used in the 2x2 grid.
struct EmojiCard: View {
    let emotion: Emotion
    var draft: JournalClass
    @ScaledMetric(relativeTo: .largeTitle) private var emojiSize: CGFloat = 40
    
    private var isSelected: Bool { draft.emotionName == emotion.name }
    
    var body: some View {
        Button {
            draft.emotionName = emotion.name
        } label: {
            VStack(spacing: 8) {
                Text(emotion.emoji)
                    .font(.system(size: emojiSize))
                Text(emotion.name)
                    .appText(.emotionName)
                    .fontWeight(isSelected ? .bold : .regular)
            }
            .foregroundColor(isSelected ? .white : .secondaryTextColor)
            .frame(maxWidth: .infinity, minHeight: 112)
            .background(
                RoundedRectangle(cornerRadius: 20)
                    .fill(isSelected ? Color.primaryTextColor : Color.white)
            )
            .overlay(alignment: .topTrailing) {
                if isSelected {
                    Image(systemName: "checkmark.circle.fill")
                        .foregroundStyle(.white)
                        .padding(10)
                }
            }
            .shadow(color: .black.opacity(0.08), radius: 4, y: 1)
        }
        .buttonStyle(.plain)
        .accessibilityLabel(emotion.name)
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }
}

/// Full-width card used instead of the grid at very large text sizes.
struct EmojiRow: View {
    let emotion: Emotion
    var draft: JournalClass
    @ScaledMetric(relativeTo: .largeTitle) private var emojiSize: CGFloat = 36
    
    private var isSelected: Bool { draft.emotionName == emotion.name }
    
    var body: some View {
        Button {
            draft.emotionName = emotion.name
        } label: {
            // Emoji and check on the first line, words below.
            // Side by side would squeeze the words at very large text.
            VStack(alignment: .leading, spacing: 4) {
                HStack {
                    Text(emotion.emoji)
                        .font(.system(size: emojiSize))
                    Spacer()
                    Image(systemName: isSelected ? "checkmark.circle.fill" : "circle")
                        .font(.title)
                        .foregroundColor(isSelected ? .primaryTextColor : .secondaryTextColor.opacity(0.5))
                }
                
                Text(emotion.name)
                    .appText(.emotionName)
                    .fontWeight(isSelected ? .bold : .regular)
                Text(emotion.hint)
                    .appText(.label)
                    .fontWeight(.regular)
                    .foregroundColor(.secondaryTextColor.opacity(0.75))
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .foregroundColor(.secondaryTextColor)
            .padding(.horizontal, 16)
            .padding(.vertical, 12)
            .frame(maxWidth: .infinity, minHeight: 64)
            .background(
                RoundedRectangle(cornerRadius: 18)
                    .fill(isSelected ? Color.primaryTextColor.opacity(0.12) : Color.white)
            )
            .overlay(
                RoundedRectangle(cornerRadius: 18)
                    .stroke(isSelected ? Color.primaryTextColor : Color.clear, lineWidth: 2)
            )
        }
        .buttonStyle(.plain)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("\(emotion.name), \(emotion.hint)")
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }
}

#Preview("Grid") {
    EmojiPicker(draft: JournalClass(emotionName: "Sedih"))
        .padding()
        .background(Color.backgroundColor)
}

#Preview("Accessibility size") {
    EmojiPicker(draft: JournalClass(emotionName: "Sedih"))
        .environment(\.dynamicTypeSize, .accessibility3)
        .padding()
        .background(Color.backgroundColor)
}
