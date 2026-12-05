//
//  ReflectionWriteScreen.swift
//  ReflectIt
//
//  Shared screen for the writing steps of the reflection flow
//  (gratitude, reflection, confession, hope).
//

import SwiftUI

struct ReflectionWriteScreen: View {

    let config: ReflectionCardConfig
    var draft: JournalClass
    var onNext: () -> Void

    var body: some View {
        ZStack(alignment: .bottom) {
            Color.backgroundColor
                .ignoresSafeArea()

            ScrollView {
                Text(config.screenTitle)
                    .font(.largeTitle)
                    .padding(.top, 20)
                    .padding(.bottom, 40)
                    .padding(.leading, 27)
                    .frame(maxWidth: .infinity, alignment: .topLeading)

                CardTextEditor(config: config, draft: draft)
                    .padding(.horizontal, 27)
                    .padding(.bottom, 100)
            }
            .scrollDismissesKeyboard(.interactively)

            PrimaryButton(text: "Selanjutnya", action: onNext)
                .padding(.horizontal, 27)
                .padding(.bottom, 10)
        }
    }
}

#Preview {
    ReflectionWriteScreen(config: .gratitude, draft: JournalClass(), onNext: {})
}
