//
//  CardTextEditor.swift
//  ReflectIt
//
//  Created by Walker Valentinus Simanjuntak on 01/05/26.
//

import SwiftUI

struct CardTextEditor: View {
    
    let config: ReflectionCardConfig
    @Bindable var draft: JournalClass
    
    var body: some View {
        let textBinding = Binding<String>(
            get: {
                draft[keyPath: config.keyPath]
            },
            set: { newValue in
                draft[keyPath: config.keyPath] = newValue
            }
        )
        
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
                
                if draft[keyPath: config.keyPath].isEmpty {
                    Text(config.placeholder)
                        .foregroundColor(Color.secondaryTextColor.opacity(0.6))
                        .italic()
                        .padding(.horizontal, 16)
                        .padding(.vertical, 20)
                        .allowsHitTesting(false)
                }
                
                TextEditor(text: textBinding)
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
