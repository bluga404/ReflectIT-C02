//  ReflectionPhase3.swift
//  ReflectIt
//
//  Created by Walker Valentinus Simanjuntak on 30/04/26.
//

import SwiftUI

struct ReflectionPhase3: View {
    
    @Binding var path: NavigationPath
    var draft: JournalClass
    
    var body: some View {
        ZStack (alignment: .bottom) {
            Color.backgroundColor
                .ignoresSafeArea()
            
            ScrollView {
                Text("Tinjau harimu\nbersama Tuhan")
                    .font(.largeTitle)
                    .padding(.top, 20)
                    .padding(.bottom, 40)
                    .padding(.leading, 27)
                    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
                
                VStack {
                    Spacer()
                    CardTextEditor(
                        config: .reflection,
                        draft: draft
                    )
                    Spacer()
                }
            }
            
            PrimaryButton(text: "Selanjutnya") {
                path.append(AppRoute.ReflectionPhase4)
            }
            .frame(maxWidth: 350)
            .frame(minHeight: 80)
        }
    }
}

#Preview {
    ReflectionPhase3(path: .constant(NavigationPath()), draft: JournalClass())
}
