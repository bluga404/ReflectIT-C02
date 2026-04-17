//
//  FirstScreen.swift
//  ReflectIt
//
//  Created by Walker Valentinus Simanjuntak on 11/04/26.
//

import SwiftUI

struct FirstScreen: View {

    var body: some View {

        // MARK: NavStack - Start
        NavigationStack {
            // MARK: VStack Wrapper - Start
            VStack {

                // MARK: Status Bar Spacer - Start
                Spacer()
                    .frame(height: 20)
                // MARK: Status Bar Spacer - End

                // MARK: VStack Title - Start
                VStack(alignment: .leading) {
                    Text("Reflections")
                        .font(.system(.largeTitle, design: .rounded))
                        .fontWeight(.bold)
                        .foregroundStyle(Color.primaryButtonAndText)
                        .frame(maxWidth: .infinity, alignment: .leading)
                }
                // MARK: VStack Title - End

                // MARK: Reflection History - Start
                VStack {
                    Spacer()
                    Text("Belum ada refleksi\nMari bicara pada-Nya")
                        .font(.body)
                        .italic()
                        .foregroundColor(Color.gray)
                        .multilineTextAlignment(.center)
                    Spacer()
                }
                // MARK: Reflection History - End

                // MARK: HStack NavLink - Start
                HStack {
                    Spacer()
                    NavigationLink {
                        SecondScreen()
                    } label: {
                        Image(systemName: "plus")
                            .foregroundColor(.white)
                            .font(.title2.bold())
                            .frame(width: 41, height: 41)
                            .background(Color.primaryButtonAndText)
                            .clipShape(RoundedRectangle(cornerRadius: 20))
                            .shadow(radius: 1)
                    }
                }
                .padding(.trailing, 20)
                // MARK: HStack NavLink - End

            }
            .padding(.horizontal)
            // MARK: VStack Wrapper - End
        }
        // NavStack - End

    }
}

#Preview {
    FirstScreen()
}
