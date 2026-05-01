//  ReflectionPhase4.swift
//  ReflectIt
//
//  Created by Walker Valentinus Simanjuntak on 30/04/26.
//

import SwiftUI

struct ReflectionPhase4: View {
    
    @State private var journalDraft = JournalModel(
        date: Date(),
        emotion: Emotion(emoji: "😊", type: .senang),
        gratitudeText: "",
        reflectionText: "",
        selfCorrectionText: "",
        hopeText: "",
        verseChapter: "Efesus 5:20",
        verseDescription: "Ucaplah syukur senantiasa...",
        songTitle: "Kunyanyi Haleluya"
    )
    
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
                        journal: $journalDraft,
                        config: .confession
                    )
                    Spacer()
                }
            }
            
            PrimaryButton(text: "Selanjutnya") {
                print("Tombol saat teduh jalan!")
            }
            .frame(maxWidth: 350)
            .frame(minHeight: 80)
        }
    }
}

#Preview {
    ReflectionPhase4()
}
