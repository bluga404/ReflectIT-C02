//
//  SecondScreen.swift
//  ReflectIt
//
//  Created by Walker Valentinus Simanjuntak on 12/04/26.
//

import SwiftUI

struct SecondScreen: View {
    
    var body: some View {
        
        // MARK: NavStack - Start
        NavigationStack {
            ScrollView {
                // MARK: VStack Wraper - Start
                VStack (alignment: .center, spacing: 20) {
                    
                    // MARK: ExpandedCardList - Start
                    VStack {
                        ExpandingCardListView()
                    }
                    // MARK: ExpandedCardList - End
                    
                    // MARK: HStack NavLink - Start
                    HStack {
                        NavigationLink {
                            ThirdScreen()
                        } label: {
                            Text("Selanjutnya")
                                .foregroundColor(.white)
                                .font(.title2.bold())
                                .frame(width: 300, height: 40)
                                .background(Color.primaryButtonAndText)
                                .clipShape(RoundedRectangle(cornerRadius: 30))
                                .shadow(radius: 1)
                        }
                    }
                    // MARK: HStack NavLink - End
                }
                .padding()
                // MARK: VStack Wraper - End
            }
        }
        .navigationTitle("Halo,")
        .navigationSubtitle("Bagaimana perasaanmu saat ini?")
        .navigationBarTitleDisplayMode(.large)
        // NavStack - End
        
    }
}

#Preview {
    SecondScreen()
}
