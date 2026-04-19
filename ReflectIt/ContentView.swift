//
//  ContentView.swift
//  ReflectIt
//
//  Created by Walker Valentinus Simanjuntak on 09/04/26.
//

import SwiftUI

/// The root container view rendered by ``ReflectItApp``.
///
/// `ContentView` is intentionally thin — its only job is to present
/// ``FirstScreen`` as the app's starting point.
///
/// A splash-screen implementation is preserved below in commented-out
/// code for future use. When re-enabled, it would display a branded
/// splash for one second before transitioning to ``FirstScreen``.
struct ContentView: View {

    // These states are kept for the splash screen feature (currently disabled).
    @State private var showSplash = true
    @State private var animationAmount = 1.0

    var body: some View {

        // MARK: Splash Screen (disabled — uncomment to re-enable)
        //        ZStack {
        //            if showSplash {
        //                SplashScreen()
        //                    .transition(.opacity)
        //                    .animation(.easeOut(duration: 0.1), value: animationAmount)
        //            } else {
        //                FirstScreen()
        //            }
        //        }
        //        .onAppear {
        //            DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
        //                withAnimation { self.showSplash = false }
        //            }
        //        }

        // Present the home screen directly.
        FirstScreen()
    }
}

#Preview {
    ContentView()
        .environment(JournalStore())
}
