//
//  EmptyHome.swift
//  ReflectIT
//
//  Shown on the home screen when there are no reflections yet
//  (DECISIONS.md, 14). The button is the one on the home screen.
//

import SwiftUI

struct EmptyHome: View {
    @ScaledMetric(relativeTo: .largeTitle) private var faceSize: CGFloat = 150

    var body: some View {
        VStack(spacing: 18) {
            MoodFace(expression: .calm, color: .faceHome, size: min(faceSize, 200), outline: .primaryTextColor)
                .breathing()
                .padding(.top, 36)

            Text("Ambil waktu sejenak")
                .appText(.screenTitle)
                .dynamicTypeSize(...DynamicTypeSize.accessibility3)
                .foregroundColor(.secondaryTextColor)
                .multilineTextAlignment(.center)
                .accessibilityAddTraits(.isHeader)

            Text("Kamu ada di tempat yang tenang. Ceritakan harimu kepada Tuhan.")
                .appText(.scripture)
                .foregroundColor(.secondaryTextColor)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
    }
}

#Preview {
    EmptyHome()
        .padding()
        .background(ScreenBackground(tint: .tintNeutral))
}
