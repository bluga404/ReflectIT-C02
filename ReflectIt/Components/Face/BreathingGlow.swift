//
//  BreathingGlow.swift
//  ReflectIT
//
//  The soft circle on "Saat Teduh" (DECISIONS.md, 19).
//  It grows and shrinks slowly. It stays still with Reduce Motion.
//

import SwiftUI

struct BreathingGlow: View {
    @ScaledMetric(relativeTo: .largeTitle) private var size: CGFloat = 110

    var body: some View {
        VStack(spacing: 8) {
            // The words come first, so they never hide under the button.
            Text("Tarik napas… hembuskan…")
                .appText(.journal)
                .foregroundColor(.primaryTextColor)
                .multilineTextAlignment(.center)

            Circle()
                .fill(
                    RadialGradient(
                        colors: [Color(hex: 0xB9D3EA), Color(hex: 0xD4E4F3), Color.backgroundColor.opacity(0)],
                        center: .center,
                        startRadius: 0,
                        endRadius: min(size, 160) / 2
                    )
                )
                .frame(width: min(size, 160), height: min(size, 160))
                .breathing(amount: 0.2, duration: 4)
                .accessibilityHidden(true)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 12)
    }
}

#Preview {
    BreathingGlow()
        .padding()
        .background(ScreenBackground(tint: .tintTeduh))
}
