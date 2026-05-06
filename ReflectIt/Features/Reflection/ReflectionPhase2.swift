//
//  ReflectionPhase2.swift
//  ReflectIt
//
//  Created by Walker Valentinus Simanjuntak on 30/04/26.
//

import SwiftUI

struct ReflectionPhase2: View {
    
    @Binding var path: NavigationPath
    var draft: JournalClass
    
    var body: some View {
        // MARK: Navigation Stack
        ZStack (alignment: .bottom) {
            Color.backgroundColor
                .ignoresSafeArea()
            
            ScrollView {
                Text("Berikan syukur\nkepada Tuhan")
                    .font(.largeTitle)
                    .padding(.top, 20)
                    .padding(.bottom, 40)
                    .padding(.leading, 27)
                    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
                
                VStack {
                    Spacer()
                    CardTextEditor(
                        config: .gratitude,
                        draft: draft
                    )
                    Spacer()
                }
            }
            
            PrimaryButton(text: "Selanjutnya") {
                path.append(AppRoute.ReflectionPhase3)
            }
            .frame(maxWidth: 350)
            .frame(minHeight: 80)
        }
    }
}

#Preview {
    ReflectionPhase2(path: .constant(NavigationPath()), draft: JournalClass())
}
