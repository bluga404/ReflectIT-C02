//
//  ContentView.swift
//  ReflectIt
//
//  Created by Walker Valentinus Simanjuntak on 09/04/26.
//

import SwiftUI

struct ContentView: View {
    @State private var showSplash = true
    @State private var animationAmount = 1.0
    var body: some View {

        // MARK: Splash Screen
        ZStack {
            if showSplash {
                SplashScreen()
                    .transition(.opacity)
                    .animation(.easeOut(duration: 0.5),
                               value: animationAmount)
            } else {
                FirstScreen()
            }
        }
        .onAppear{
            DispatchQueue.main
                .asyncAfter(deadline: .now() + 3)
            {
                withAnimation{
                    self.showSplash = false
                }
            }
        }
        
    }
}

#Preview {
    ContentView()
}

