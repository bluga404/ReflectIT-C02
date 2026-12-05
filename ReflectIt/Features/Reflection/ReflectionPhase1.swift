//
//  ReflectionPhase1.swift
//  ReflectIT
//
//  "Saat Teduh": a quiet moment before writing. No text box.
//
//  Created by Walker Valentinus Simanjuntak on 30/04/26.
//

import SwiftUI

struct ReflectionPhase1: View {
    
    @Binding var path: NavigationPath
    var draft: JournalClass
    
    var body: some View {
        FlowScreen(
            step: 3,
            title: "Posisikan dirimu di Hadirat Tuhan",
            tint: .tintTeduh
        ) {
            path.append(AppRoute.ReflectionPhase2)
        } content: {
            VStack(spacing: 12) {
                CardOnly()
                BreathingGlow()
            }
        }
    }
}

#Preview {
    NavigationStack {
        ReflectionPhase1(path: .constant(NavigationPath()), draft: JournalClass())
    }
}
