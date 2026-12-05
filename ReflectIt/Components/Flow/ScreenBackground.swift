//
//  ScreenBackground.swift
//  ReflectIT
//
//  Cream background with a soft color at the top that fades away.
//

import SwiftUI

struct ScreenBackground: View {
    let tint: Color
    /// How far down the color reaches.
    var height: CGFloat = 340

    var body: some View {
        ZStack(alignment: .top) {
            Color.backgroundColor

            LinearGradient(
                colors: [tint, Color.backgroundColor],
                startPoint: .top,
                endPoint: .bottom
            )
            .frame(height: height)
        }
        .ignoresSafeArea()
        .animation(.easeInOut(duration: 0.35), value: tint)
    }
}

#Preview {
    ScreenBackground(tint: Color.faceSedih.opacity(0.45))
}
