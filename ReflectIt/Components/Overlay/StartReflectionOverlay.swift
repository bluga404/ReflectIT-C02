//
//  StartReflectionOverlay.swift
//  ReflectIT
//
//  Created by Walker Valentinus Simanjuntak on 30/04/26.
//

import SwiftUI

struct StartReflectionOverlay: View {
    var body: some View {
        Text("Marilah kepada-Ku semua yang letih lesu dan berbeban berat, Aku akan memberi kelegaan kepadamu.")
            .font(.body)
            .lineSpacing(4)
            .foregroundColor(.secondaryTextColor)
            .multilineTextAlignment(.leading)
            .infoCard()
    }
}

#Preview {
    StartReflectionOverlay()
        .padding()
        .background(Color.backgroundColor)
}
