//
//  ExpandingCardListView.swift
//  ReflectIt
//
//  Created by Walker Valentinus Simanjuntak on 12/04/26.
//

import SwiftUI

struct ExpandingCardListView: View {
    
    // Define selected card index
    @State private var selectedCardIndex: Int? = nil
    
    // Define emojis
    let emojis = [
        EmojiItem(
            emojiName: "Senang",
            emoji: "😊",
            color: .secondaryButtonAndText, // Menggunakan warna yang lebih ceria
            description: "Pilih ini untuk merayakan momen bahagia, rasa syukur, atau ketenangan hati yang sedang kamu rasakan saat ini."
        ),
        EmojiItem(
            emojiName: "Sedih",
            emoji: "😢",
            color: .secondaryButtonAndText,
            description: "Pilih ini jika kamu merasa terluka, kehilangan, atau sedang ingin mengekspresikan rasa duka yang kamu alami."
        ),
        EmojiItem(
            emojiName: "Marah",
            emoji: "😡",
            color: .secondaryButtonAndText,
            description: "Pilih emoji ini jika kamu merasakan marah akan sesuatu, benci akan orang lain, atau merasa kesal yang mendalam."
        ),
        EmojiItem(
            emojiName: "Takut",
            emoji: "😨",
            color: .secondaryButtonAndText,
            description: "Gunakan jika kamu merasa cemas untuk menghadapi situasi yang ada di depanmu."
        ),
        EmojiItem(
            emojiName: "Terkejut",
            emoji: "😲",
            color: .secondaryButtonAndText,
            description: "Pilih ini jika terjadi sesuatu yang tidak terduga, baik itu hal yang luar biasa maupun hal yang membingungkanmu."
        ),
        EmojiItem(
            emojiName: "Muak",
            emoji: "🥴",
            color: .secondaryButtonAndText,
            description: "Pilih ini saat kamu merasa sudah mencapai batas kesabaran atau merasa sangat terganggu secara fisik maupun emosional."
        ),
        EmojiItem(
            emojiName: "Jijik",
            emoji: "🤢",
            color: .secondaryButtonAndText,
            description: "Gunakan jika kamu merasa tidak suka, merendahkan, atau merasa ada sesuatu yang tidak sejalan dengan nilai-nilaimu."
        )
    ]
    
    var body: some View {
        
                VStack(spacing: 20) {
                    ForEach(emojis.indices, id: \.self,){
                        index in
                        ExpandingCardView(item: emojis[index], isExpanded: selectedCardIndex == index)
                            .onTapGesture {
                                withAnimation(.spring(response: 0.5, dampingFraction: 0.7, blendDuration: 0.5)) {
                                    if selectedCardIndex == index {
                                        selectedCardIndex = nil
                                    } else {
                                        selectedCardIndex = index
                                    }
                                }
                            }
                            .padding(.horizontal, selectedCardIndex == index ? 10 : 20)
                    }
                }
                .padding()
        
    }
}

#Preview {
    ExpandingCardListView()
}
