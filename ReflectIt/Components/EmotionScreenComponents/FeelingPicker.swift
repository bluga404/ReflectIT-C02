//
//  FeelingPicker.swift
//  ReflectIT
//
//  Pick one feeling (DECISIONS.md, 15).
//  One big face shows the pick. A row of four small faces is the choice.
//  It starts with no pick, so "Selanjutnya" stays off until the person taps.
//  At accessibility text sizes the row turns into a list.
//

import SwiftUI

struct FeelingPicker: View {
    let draft: JournalClass
    @Environment(\.dynamicTypeSize) private var typeSize
    @ScaledMetric(relativeTo: .largeTitle) private var bigFaceSize: CGFloat = 170

    private let emotions = Emotion.emotionList

    var body: some View {
        Group {
            if typeSize.isAccessibilitySize {
                list
            } else {
                faceAndRow
            }
        }
        .sensoryFeedback(.selection, trigger: draft.emotionName)
    }

    private var current: Emotion? { draft.selectedEmotion }

    private func select(_ emotion: Emotion) {
        withAnimation(.easeInOut(duration: 0.3)) {
            draft.emotionName = emotion.name
        }
    }

    // MARK: Normal text sizes
    private var faceAndRow: some View {
        VStack(spacing: 14) {
            MoodFace(
                expression: current?.type.faceExpression ?? .neutral,
                color: current?.type.faceColor ?? .faceCalm,
                size: min(bigFaceSize, 210)
            )
            .padding(.top, 8)

            Text(current?.type.sentence ?? "Pilih perasaanmu.")
                .appText(.cardTitle)
                .foregroundColor(.secondaryTextColor)
                .multilineTextAlignment(.center)
                .frame(maxWidth: .infinity)

            HStack(spacing: 4) {
                ForEach(emotions, id: \.id) { emotion in
                    FeelingChip(
                        emotion: emotion,
                        isSelected: current?.name == emotion.name
                    ) { select(emotion) }
                }
            }
            .padding(10)
            .background(
                RoundedRectangle(cornerRadius: 26)
                    .fill(Color.white)
                    .shadow(color: .black.opacity(0.08), radius: 8, y: 3)
            )
            .padding(.top, 6)
        }
    }

    // MARK: Accessibility text sizes
    private var list: some View {
        VStack(spacing: 12) {
            ForEach(emotions, id: \.id) { emotion in
                FeelingRow(
                    emotion: emotion,
                    isSelected: current?.name == emotion.name
                ) { select(emotion) }
            }
        }
    }
}

/// One small face in the row.
private struct FeelingChip: View {
    let emotion: Emotion
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack(spacing: 6) {
                MoodFace(
                    expression: emotion.type.faceExpression,
                    color: emotion.type.faceColor,
                    size: 50
                )
                .saturation(isSelected ? 1 : 0.2)
                .opacity(isSelected ? 1 : 0.8)
                .overlay(
                    Circle()
                        .stroke(Color.primaryTextColor, lineWidth: 2)
                        .padding(-5)
                        .opacity(isSelected ? 1 : 0)
                )
                .padding(5)

                Text(emotion.name)
                    .appText(.note)
                    .fontWeight(isSelected ? .bold : .regular)
                    .foregroundColor(.secondaryTextColor)
                    .lineLimit(1)
                    .minimumScaleFactor(0.8)
            }
            .frame(maxWidth: .infinity, minHeight: 44)
            .padding(.vertical, 4)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityLabel(emotion.name)
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }
}

/// One full-width row, used at accessibility text sizes.
private struct FeelingRow: View {
    let emotion: Emotion
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 14) {
                MoodFace(
                    expression: emotion.type.faceExpression,
                    color: emotion.type.faceColor,
                    size: 56
                )

                VStack(alignment: .leading, spacing: 2) {
                    Text(emotion.name)
                        .appText(.emotionName)
                        .fontWeight(isSelected ? .bold : .regular)
                    Text(emotion.hint)
                        .appText(.label)
                        .fontWeight(.regular)
                        .foregroundColor(.secondaryTextColor.opacity(0.75))
                }
                .frame(maxWidth: .infinity, alignment: .leading)

                Image(systemName: isSelected ? "checkmark.circle.fill" : "circle")
                    .font(.title2)
                    .foregroundColor(isSelected ? .primaryTextColor : .secondaryTextColor.opacity(0.5))
                    .accessibilityHidden(true)
            }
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

#Preview("Nothing picked") {
    FeelingPicker(draft: JournalClass())
        .padding()
        .background(Color.backgroundColor)
}

#Preview("Sedih") {
    FeelingPicker(draft: JournalClass(emotionName: "Sedih"))
        .padding()
        .background(Color.backgroundColor)
}

#Preview("Accessibility size") {
    FeelingPicker(draft: JournalClass(emotionName: "Sedih"))
        .environment(\.dynamicTypeSize, .accessibility3)
        .padding()
        .background(Color.backgroundColor)
}
