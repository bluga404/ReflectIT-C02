//
//  StartReflectionOverlay.swift
//  ReflectIt
//
//  Created by Walker Valentinus Simanjuntak on 30/04/26.
//

import SwiftUI

struct StartReflectionOverlay: View {
    var body: some View {
        
        let displayText = "Marilah kepada-Ku semua yang letih lesu dan berbeban berat, Aku akan memberi kelegaan kepadamu."
        
        VStack(alignment: .leading, spacing: 8) {
            Text(displayText)
                .font(.body)
                .lineSpacing(4)
                .foregroundColor(.black)
                .multilineTextAlignment(.leading)
            
        }
        .padding(.horizontal, 24)
        .padding(EdgeInsets(top: 20, leading: 0, bottom: 90, trailing: 0))
        .frame(maxWidth: 350, minHeight: 80, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color.tertiaryTextColor)
        )
    }
    
    @ViewBuilder
    func quoteIcon(name: String) -> some View {
        Image(systemName: name)
            .resizable()
            .scaledToFit()
            .frame(width: 30, height: 30)
            .foregroundColor(.primaryTextColor)
            .opacity(0.1)
    }
}

#Preview {
    StartReflectionOverlay()
}
