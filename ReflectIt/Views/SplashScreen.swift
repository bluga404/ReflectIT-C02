//
//  SplashScreen.swift
//  ReflectIt
//
//  Created by Walker Valentinus Simanjuntak on 11/04/26.
//

import SwiftUI

struct SplashScreen: View {
    
    // Check system appearance
    @Environment(\.colorScheme) private var colorScheme
    
    var body: some View {
        ZStack {
            Image(colorScheme == .light ? "light" : "dark")
                .resizable()
                .scaledToFit()
        }
    }
}

#Preview {
    SplashScreen()
}
