//
//  ReflectionPhase1.swift
//  ReflectIT
//
//  Created by Walker Valentinus Simanjuntak on 30/04/26.
//

import SwiftUI

struct ReflectionPhase1: View {
    
    @Binding var path: NavigationPath
    var draft: JournalClass
    
    var body: some View {
        FlowScreen(step: 3, title: "Posisikan dirimu di Hadirat Tuhan") {
            path.append(AppRoute.ReflectionPhase2)
        } content: {
            CardOnly()
        }
    }
}

#Preview {
    NavigationStack {
        ReflectionPhase1(path: .constant(NavigationPath()), draft: JournalClass())
    }
}
