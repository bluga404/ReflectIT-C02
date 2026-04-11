//
//  FirstScreen.swift
//  ReflectIt
//
//  Created by Walker Valentinus Simanjuntak on 11/04/26.
//

import SwiftUI

struct FirstScreen: View {
    var body: some View {
        
        NavigationStack {
            VStack(spacing: 32) {

                // Greeting Text
                VStack(spacing: 8) {
                    Text("Shalom! 👋")
                        .font(.system(size: 38, weight: .bold, design: .rounded))

                    Text("Mari mulai refleksi rohanimu hari ini!")
                        .font(.system(size: 16, weight: .medium, design: .rounded))
                        .foregroundColor(.secondary)
                        .multilineTextAlignment(.center)
                }
                .padding()

                // Reflection cards will appear here
                Spacer()

                // Action Button
                NavigationLink {
                    SecondScreen()
                } label: {
                    HStack(spacing: 10) {
                        Image(systemName: "plus.circle.fill")
                            .font(.system(size: 20, weight: .semibold))
                        Text("Mulai Refleksi Baru")
                            .font(.system(size: 17, weight: .semibold, design: .rounded))
                    }
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 16)
                    .background(Color.accentColor)
                    .clipShape(RoundedRectangle(cornerRadius: 16))
                }
                .padding(.horizontal, 24)
                .padding(.bottom, 48)
            }
            .padding(.horizontal, 24)
        }
        
    }
}

#Preview {
    FirstScreen()
}
