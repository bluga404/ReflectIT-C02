//
//  HomeScreen.swift
//  ReflectIt
//
//  Created by Walker Valentinus Simanjuntak on 28/04/26.
//

import SwiftUI

struct HomeScreen: View {
    
    @State private var journalHistory: [journalModel] = []
    
    var body: some View {
        // MARK: Navigation Stack
        ZStack (alignment: .bottom) {
            Color.backgroundColor
                .ignoresSafeArea()
            
            if journalHistory.isEmpty {
                Text("Home Screen")
                    .padding(.top, 20)
                    .padding(.leading, 27)
                    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
                
                VStack {
                    Spacer()
                    Text("Belum ada refleksi,\nMari bicara pada-Nya")
                    Spacer()
                }
            } else {
                ScrollView {
                    Text("ReflectiT")
                        .padding(.top, 60)
                        .padding(.leading, 27)
                        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
                    
                    // Logic for showing the history
                }
            }
            
            PrimaryButton(text: "Tambah Refleksi", image: "plus") {
                print("Tombol tambah refleksi jalan!")
            }
            .padding(.horizontal, 27)
            .padding(.bottom, 10)
        }
    }
}

#Preview {
    HomeScreen()
}
