//  ReflectionPhase4.swift
//  ReflectIt
//
//  Created by Walker Valentinus Simanjuntak on 30/04/26.
//

import SwiftUI

struct ReflectionPhase4: View {
    
    @Binding var path: NavigationPath
    var draft: JournalClass
    
    var body: some View {
        ZStack (alignment: .bottom) {
            Color.backgroundColor
                .ignoresSafeArea()
            
            ScrollView {
                Text("Sadari setiap\nkekurangan diri")
                    .font(.largeTitle)
                    .padding(.top, 20)
                    .padding(.bottom, 40)
                    .padding(.leading, 27)
                    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
                
                VStack {
                    Spacer()
                    CardTextEditor(
                        config: .confession,
                        draft: draft
                    )
                    Spacer()
                }
            }
            
            PrimaryButton(text: "Selanjutnya") {
                path.append(AppRoute.ReflectionPhase5)
            }
            .frame(maxWidth: 350)
            .frame(minHeight: 80)
        }
    }
}

#Preview {
    ReflectionPhase4(path: .constant(NavigationPath()), draft: JournalClass())
}
