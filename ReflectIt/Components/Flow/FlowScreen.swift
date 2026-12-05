//
//  FlowScreen.swift
//  ReflectIT
//
//  One frame for every screen in the reflection flow:
//  step bar, title, scrolling content, and a button pinned to the bottom.
//  Content scrolls, so large text and small phones still work.
//

import SwiftUI

struct FlowScreen<Content: View>: View {
    let step: Int
    let title: String
    var buttonTitle: String = "Selanjutnya"
    var buttonImage: String? = nil
    var buttonDisabled: Bool = false
    /// Color at the top of the screen. It fades into the cream background.
    var tint: Color = .backgroundColor
    let action: () -> Void
    @ViewBuilder var content: Content

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                StepProgressBar(current: step, total: Layout.totalSteps)

                Text(title)
                    .appText(.screenTitle)
                    .dynamicTypeSize(...DynamicTypeSize.accessibility3)
                    .foregroundColor(.secondaryTextColor)
                    .accessibilityAddTraits(.isHeader)

                content
            }
            .padding(.horizontal, Layout.margin)
            .padding(.top, 8)
            .padding(.bottom, 16)
            // Tap anywhere outside the text box to close the keyboard.
            .contentShape(Rectangle())
            .onTapGesture { hideKeyboard() }
        }
        .scrollDismissesKeyboard(.interactively)
        .toolbar {
            ToolbarItemGroup(placement: .keyboard) {
                Spacer()
                Button("Selesai") { hideKeyboard() }
            }
        }
        .background(ScreenBackground(tint: tint))
        .safeAreaInset(edge: .bottom) {
            PrimaryButton(text: buttonTitle, image: buttonImage, action: action)
                .disabled(buttonDisabled)
                .padding(.horizontal, Layout.margin)
                .padding(.vertical, 10)
                .background(Color.backgroundColor)
        }
    }
}

#Preview {
    NavigationStack {
        FlowScreen(step: 2, title: "Contoh judul", action: {}) {
            Text("Isi layar")
                .infoCard()
        }
    }
}
