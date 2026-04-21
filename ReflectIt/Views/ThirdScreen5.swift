//
//  ThirdScreen5.swift
//  ReflectIt
//
//  Created by Walker Valentinus Simanjuntak on 22/04/26.
//

import SwiftUI

struct ThirdScreen5: View {
    
    @State private var hopeText: String = ""
    @Binding var path: NavigationPath
    
    var body: some View {
        VStack(spacing: 0) { // Container utama statis
            
            // MARK: Title (Statis di atas)
            VStack(alignment: .leading) {
                Text("Invite God to be")
                    .font(.system(.largeTitle, design: .serif))
                    .fontWeight(.regular)
                    .foregroundStyle(Color.secondaryTextColor)
                    .frame(maxWidth: .infinity, alignment: .leading)
                
                Text("with you tomorrow")
                    .font(.system(.largeTitle, design: .serif))
                    .italic()
                    .foregroundStyle(Color.primaryTextColor)
                    .frame(maxWidth: .infinity, alignment: .leading)
            }
            .padding(.horizontal)
            .padding(.bottom, 10)
            
            // MARK: Scrollable Content
            ScrollView(.vertical, showsIndicators: false) {
                VStack(spacing: 24) {
                    
                    // MARK: Harapan Card
                    VStack {
                        Text("'Harapan'")
                            .font(.system(.largeTitle, design: .serif))
                            .italic()
                            .foregroundColor(Color.secondaryTextColor)
                        
                        Text("Apa harapan atau kekhawatiranmu untuk esok yang ingin kamu serahkan pada-Nya?")
                            .font(.system(.body, weight: .regular))
                            .foregroundColor(Color.secondaryTextColor)
                            .multilineTextAlignment(.center)
                            .padding()
                    }
                    .frame(maxWidth: 286, minHeight: 200)
                    .background(Color.tertiaryTextColor)
                    .cornerRadius(12)
                    
                    // MARK: Input Section
                    VStack(alignment: .leading, spacing: 8) {
                        ZStack(alignment: .topLeading) {
                            if hopeText.isEmpty {
                                Text("Aku menyerahkan rasa cemas ini dan percaya Tuhan akan…")
                                    .font(.system(.body, weight: .thin))
                                    .foregroundColor(Color.secondaryTextColor.opacity(0.6))
                                    .italic()
                                    .padding(.horizontal, 16)
                                    .padding(.vertical, 20)
                                    .allowsHitTesting(false)
                            }
                            
                            TextEditor(text: $hopeText)
                                .frame(height: 300)
                                .padding(12)
                                .scrollContentBackground(.hidden)
                                .background(Color.gray.opacity(0.3))
                                .cornerRadius(12)
                        }
                    }
                    .frame(maxWidth: 286)
                }
                .padding(.vertical)
                .frame(maxWidth: .infinity)
            }
            .onTapGesture {
                hideKeyboard()
            }
            
            // MARK: Finish Button (Statis di bawah)
            HStack {
                Spacer()
                Button {
                    // Kembali ke layar awal (FirstScreen)
                    path.removeLast(path.count)
                } label: {
                    Text("Selesai")
                        .font(.body.bold())
                        .foregroundColor(.white)
                        .frame(width: 242, height: 56)
                        .background(Color.primaryTextColor.gradient)
                        .cornerRadius(30)
                }
                Spacer()
            }
            .padding(.top, 10)
            .padding(.bottom, 5)
        }
        .padding(.horizontal)
        .background(Color.backgroundColor)
        .navigationTitle(Text("langkah 5 dari 5"))
    }
}

#Preview {
    ThirdScreen5(path: .constant(NavigationPath()))
}
