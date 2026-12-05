//
//  CardOnly.swift
//  ReflectIT
//
//  Created by Walker Valentinus Simanjuntak on 01/05/26.
//

import SwiftUI

struct CardOnly: View {
    
    var body: some View {
        PromptCard(
            title: "Saat Teduh",
            text: "Ambil waktu sejenak untuk memejamkan mata dan berdoa, serta hadir di hadapan Tuhan, bernafas dengan perlahan dan tenangkan pikiran."
        )
    }
}

#Preview {
    CardOnly()
        .padding()
        .background(Color.backgroundColor)
}
