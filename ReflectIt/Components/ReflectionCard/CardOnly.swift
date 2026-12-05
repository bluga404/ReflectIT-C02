//
//  CardOnly.swift
//  ReflectIt
//
//  Created by Walker Valentinus Simanjuntak on 01/05/26.
//

import SwiftUI

struct CardOnly: View {
    
    var body: some View {
        VStack(spacing: 16) {
            
            // HEADER
            VStack(spacing: 8) {
                Text("Saat Teduh")
                    .font(.largeTitle)
                
                Text("Ambil waktu sejenak untuk memejamkan mata dan berdoa, serta hadir di hadapan Tuhan, bernafas dengan perlahan dan tenangkan pikiran.")
                    .multilineTextAlignment(.center)
            }
            .padding()
            .frame(maxWidth: 350)
            .background(
                RoundedRectangle(cornerRadius: 16)
                    .fill(Color.tertiaryTextColor)
            )
        }
        .padding(.horizontal, 27)
    }
}
