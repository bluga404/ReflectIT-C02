//
//  EmotionScreen.swift
//  ReflectIT
//
//  Created by Walker Valentinus Simanjuntak on 29/04/26.
//

import SwiftUI

struct EmotionScreen: View {
    
    @Binding var path: NavigationPath
    var draft: JournalClass
    
    var body: some View {
        // The button stays disabled until a feeling is picked (BE-1).
        // The color at the top follows the picked feeling.
        FlowScreen(
            step: 1,
            title: "Apa yang kamu rasakan hari ini?",
            buttonDisabled: draft.selectedEmotion == nil,
            tint: draft.selectedEmotion?.type.gradientTint ?? Color.faceCalm.opacity(0.45)
        ) {
            path.append(AppRoute.VerseScreen)
        } content: {
            FeelingPicker(draft: draft)
        }
    }
}

#Preview {
    NavigationStack {
        EmotionScreen(path: .constant(NavigationPath()), draft: JournalClass())
    }
}
