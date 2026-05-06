//  ReflectionPhase5.swift
//  ReflectIt
//
//  Created by Walker Valentinus Simanjuntak on 30/04/26.
//

import SwiftUI

struct ReflectionPhase5: View {

    @Binding var path: NavigationPath
    var draft: JournalClass
    var onFinish: () -> Void
    
    var body: some View {
        ZStack (alignment: .bottom) {
            Color.backgroundColor
                .ignoresSafeArea()
            
            ScrollView {
                Text("Undang Tuhan untuk\nmembimbingmu")
                    .font(.largeTitle)
                    .padding(.top, 20)
                    .padding(.bottom, 40)
                    .padding(.leading, 27)
                    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
                
                VStack {
                    Spacer()
                    CardTextEditor(
                        config: .hope,
                        draft: draft
                    )
                    Spacer()
                }
            }
            
            PrimaryButton(text: "Selanjutnya") {
                onFinish()
                path = NavigationPath()
            }
            .frame(maxWidth: 350)
            .frame(minHeight: 80)
        }
    }
}

#Preview {
    ReflectionPhase5(path: .constant(NavigationPath()), draft: JournalClass(), onFinish: {})
}
