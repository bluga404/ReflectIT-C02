//
//  Breathing.swift
//  ReflectIT
//
//  Slowly grows and shrinks, like a breath.
//  It stays still when the person turned on Reduce Motion.
//

import SwiftUI

private struct Breathing: ViewModifier {
    let amount: CGFloat
    let duration: Double
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var inhaled = false

    func body(content: Content) -> some View {
        content
            .scaleEffect(inhaled ? 1 + amount : 1)
            .onAppear {
                guard !reduceMotion else { return }
                withAnimation(.easeInOut(duration: duration).repeatForever(autoreverses: true)) {
                    inhaled = true
                }
            }
    }
}

extension View {
    func breathing(amount: CGFloat = 0.05, duration: Double = 4) -> some View {
        modifier(Breathing(amount: amount, duration: duration))
    }
}
