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
        VStack(spacing: 8) {
            Text(title)
                .font(.title)
                .foregroundColor(.secondaryTextColor)
                .accessibilityAddTraits(.isHeader)

            Text(text)
                .font(.body)
                .foregroundColor(.secondaryTextColor)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
        .padding(20)
        .background(
            RoundedRectangle(cornerRadius: Layout.cardRadius)
                .fill(Color.tertiaryTextColor)
        )
        .accessibilityElement(children: .combine)
    }
}
