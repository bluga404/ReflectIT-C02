//
//  CardTextEditor.swift
//  ReflectIT
//
//  Created by Walker Valentinus Simanjuntak on 01/05/26.
//

import SwiftUI

struct CardTextEditor: View {
    
    let config: ReflectionCardConfig
    @Bindable var draft: JournalClass
    
    var body: some View {
        let textBinding = Binding<String>(
            get: { draft[keyPath: config.keyPath] },
            set: { draft[keyPath: config.keyPath] = $0 }
        )
        
        VStack(spacing: 16) {
            PromptCard(title: config.title, text: config.description)
            
            if config.showsVerse, let verse = draft.selectedVerse {
                VerseLine(verse: verse)
            }
            
            ZStack(alignment: .topLeading) {
                TextEditor(text: textBinding)
                    .appText(.journal)
                    .foregroundColor(.secondaryTextColor)
                    .frame(minHeight: 240)
                    .padding(12)
                    .scrollContentBackground(.hidden)
                    .background(Color.white)
                    .cornerRadius(12)
                    .accessibilityLabel(config.title)
                    .accessibilityHint(config.placeholder)
                
                // Drawn after the editor so the white box does not cover it.
                if draft[keyPath: config.keyPath].isEmpty {
                    Text(config.placeholder)
                        .appText(.journal)
                        .italic()
                        .foregroundColor(Color.secondaryTextColor.opacity(0.65))
                        .padding(.horizontal, 14)
                        .padding(.vertical, 20)
                        .allowsHitTesting(false)
                        .accessibilityHidden(true)
                }
            }
        }
    }
}
