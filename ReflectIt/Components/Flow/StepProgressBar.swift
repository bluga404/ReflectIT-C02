//
//  StepProgressBar.swift
//  ReflectIT
//
//  Thin bar that shows where you are in the reflection.
//

import SwiftUI

struct StepProgressBar: View {
    let current: Int
    let total: Int

    var body: some View {
        HStack(spacing: 4) {
            ForEach(1...total, id: \.self) { step in
                Capsule()
                    .fill(step <= current ? Color.primaryTextColor : Color.primaryTextColor.opacity(0.15))
                    .frame(height: 4)
            }
        }
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("Langkah \(current) dari \(total)")
    }
}

#Preview {
    StepProgressBar(current: 3, total: Layout.totalSteps)
        .padding()
}
