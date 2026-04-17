//
//  SwiftUIView.swift
//  ReflectIt
//
//  Created by Walker Valentinus Simanjuntak on 11/04/26.
//

import SwiftUI

struct ExpandingCardView: View {

    var item: EmojiItem
    var isExpanded: Bool

    var body: some View {

        // MARK: Emoji Extendable Card
        // VStack Start
        VStack(alignment: .leading, spacing: 10) {
            // Get emoji name
            Text(item.emojiName)
                .font(
                    .system(
                        size: 34,
                        weight: .bold)
                )
                .padding(.horizontal)
                .foregroundColor(.white)

            if isExpanded {
                Text(item.emoji)
                    .font(.system(size: 34))
                    .padding([.horizontal])
                Text(item.description)
                    .font(.system(size: 15))
                    .padding([.horizontal, .bottom])
                    .foregroundColor(.white)
                    .transition(.opacity.combined(with: .move(edge: .bottom)))
            }
        }
        .frame(maxWidth: .infinity)
        .frame(height: isExpanded ? 178 : 77)
        .background(Color(isExpanded ? .primaryButtonAndText : item.color))
        .cornerRadius(20)
        .shadow(
            color: item.color.opacity(0.4),
            radius: 10,
            x: 0,
            y: 5
        )
        .overlay(
            RoundedRectangle(cornerRadius: 20)
                .stroke(Color.white.opacity(0.5), lineWidth: 1)
        )
        // VStack End

    }

}
