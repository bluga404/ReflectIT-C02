//
//  ReflectionWriteScreen.swift
//  ReflectIT
//
//  Shared screen for the writing steps of the reflection flow
//  (gratitude, reflection, confession, hope).
//

import SwiftUI

struct ReflectionWriteScreen: View {

    let config: ReflectionCardConfig
    var draft: JournalClass
    var onNext: () -> Void

    private var isLastStep: Bool { config.step == Layout.totalSteps }

    var body: some View {
        FlowScreen(
            step: config.step,
            title: config.screenTitle,
            buttonTitle: isLastStep ? "Selesai" : "Selanjutnya",
            buttonImage: isLastStep ? "checkmark" : nil,
            tint: draft.screenTint,
            action: onNext
        ) {
            CardTextEditor(config: config, draft: draft)
        }
    }
}

#Preview {
    NavigationStack {
        ReflectionWriteScreen(config: .gratitude, draft: JournalClass(), onNext: {})
    }
}
