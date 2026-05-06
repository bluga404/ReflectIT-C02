//
//  ReflectionPhase1.swift
//  ReflectIt
//
//  Created by Walker Valentinus Simanjuntak on 30/04/26.
//

import SwiftUI

struct ReflectionPhase1: View {
    
    @Binding var path: NavigationPath
    var draft: JournalClass
    
    var body: some View {
        // MARK: Navigation Stack
        ZStack (alignment: .bottom) {
            Color.backgroundColor
                .ignoresSafeArea()
            
            Text("Posisikan dirimu di\nHadirat Tuhan")
                .font(.largeTitle)
                .padding(.top, 20)
                .padding(.leading, 27)
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
            
            VStack {
                Spacer()
                CardOnly()
                Spacer()
            }
            
            PrimaryButton(text: "Selanjutnya") {
                path.append(AppRoute.ReflectionPhase2)
                print("Item: \(draft.verseChapter)")
            }
            .frame(maxWidth: 350)
            .frame(minHeight: 80)
        }
    }
}

#Preview {
    ReflectionPhase1(path: .constant(NavigationPath()), draft: JournalClass())
}
