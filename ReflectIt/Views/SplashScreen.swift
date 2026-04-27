//
//  SplashScreen.swift
//  ReflectIt
//
//  Created by Walker Valentinus Simanjuntak on 27/04/26.
//

import SwiftUI

struct SplashScreen: View {
    var body: some View {
        ZStack {
            Image("reflectiT")
                .resizable()
                .scaledToFit()
        }
    }
}

#Preview {
    SplashScreen()
}
