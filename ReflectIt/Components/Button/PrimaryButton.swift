//
//  PrimaryButton.swift
//  ReflectIT
//
//  Created by Walker Valentinus Simanjuntak on 29/04/26.
//

import SwiftUI

struct PrimaryButton: View {
    var text: String
    var image: String? = nil
    var action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack(spacing: 8) {
                if let imageName = image {
                    Image(systemName: imageName)
                        .accessibilityHidden(true)
                }
                Text(text)
                    .appText(.button)
            }
            .frame(maxWidth: .infinity, minHeight: 30)
        }
        .buttonStyle(.borderedProminent)
        .controlSize(.large)
        // Keeps the pinned button bar from filling the screen at the largest sizes.
        .dynamicTypeSize(...DynamicTypeSize.accessibility2)
        .tint(Color.primaryTextColor)
    }
}

#Preview {
    PrimaryButton(text: "Selanjutnya", image: "arrow.forward") {}
        .padding()
}
