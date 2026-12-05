//
//  PromptCard.swift
//  ReflectIT
//
//  Cream card with a heading and a short guide text.
//

import SwiftUI

struct PromptCard: View {
    let title: String
    let text: String

    var body: some View {
        // Left aligned: centered text is harder to read over several lines.
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .appText(.cardTitle)
                .foregroundColor(.secondaryTextColor)
                .accessibilityAddTraits(.isHeader)

            Text(text)
                .appText(.journal)
                .foregroundColor(.secondaryTextColor)
                .multilineTextAlignment(.leading)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(20)
        .background(
            RoundedRectangle(cornerRadius: Layout.cardRadius)
                .fill(Color.tertiaryTextColor)
        )
        .accessibilityElement(children: .combine)
    }
}
