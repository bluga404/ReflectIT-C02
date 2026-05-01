//
//  CardTextEditor.swift
//  ReflectIt
//
//  Created by Walker Valentinus Simanjuntak on 01/05/26.
//

import SwiftUI

struct CardTextEditor: View {
    
    @Binding var journal: JournalModel
    let config: ReflectionCardConfig
    
    var body: some View {
        VStack(spacing: 16) {
            
            // HEADER
            VStack(spacing: 8) {
                Text(config.title)
                    .font(.largeTitle)
                
                Text(config.description)
                    .multilineTextAlignment(.center)
            }
            .padding()
            .frame(maxWidth: 350)
            .background(
                RoundedRectangle(cornerRadius: 16)
                    .fill(Color.tertiaryTextColor)
            )
            
            // INPUT
            ZStack(alignment: .topLeading) {
                
                if journal[keyPath: config.keyPath].isEmpty {
                    Text(config.placeholder)
                        .foregroundColor(Color.secondaryTextColor.opacity(0.6))
                        .italic()
                        .padding(.horizontal, 16)
                        .padding(.vertical, 20)
                        .allowsHitTesting(false)
                }
                
                TextEditor(
                    text: Binding(
                        get: { journal[keyPath: config.keyPath] },
                        set: { journal[keyPath: config.keyPath] = $0 }
                    )
                )
                .frame(height: 300)
                .padding(12)
                .scrollContentBackground(.hidden)
                .background(Color.gray.opacity(0.1))
                .cornerRadius(12)
            }
            .frame(maxWidth: 350)
        }
    }
}
