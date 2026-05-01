//
//  PrimaryButton.swift
//  ReflectIt
//
//  Created by Walker Valentinus Simanjuntak on 29/04/26.
//

import SwiftUI

struct PrimaryButton: View {
    var text: String
    var image: String? = nil
    var height: CGFloat = 30
    var width: CGFloat = 350
    var action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack(spacing: 8) {
                if let imageName = image {
                    Image(systemName: imageName)
                }
                Text(text)
            }
            .frame(maxWidth: width)
            .frame(height: height)
        }
        .buttonStyle(.borderedProminent)
        .tint(Color.primaryTextColor)
    }
}
