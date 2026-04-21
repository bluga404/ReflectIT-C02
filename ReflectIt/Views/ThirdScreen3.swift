//
//  ThirdScreenPartThree.swift
//  ReflectIt
//
//  Created by Walker Valentinus Simanjuntak on 22/04/26.
//

import SwiftUI

struct ThirdScreen3: View {
    
    @State private var reflectionText: String = ""
    let verseText = "Lebih Baik Berlindung pada Tuhan, daripada percaya kepada manusia."
    let verseReference = "Mazmur 118:18"
    @Binding var path: NavigationPath
    
    var body: some View {
        VStack(spacing: 0) { // Container utama statis
            
            // MARK: Title (Statis di atas)
            VStack(alignment: .leading) {
                Text("Review the day")
                    .font(.system(.largeTitle, design: .serif))
                    .fontWeight(.regular)
                    .foregroundStyle(Color.secondaryTextColor)
                    .frame(maxWidth: .infinity, alignment: .leading)
                
                Text("attending to God")
                    .font(.system(.largeTitle, design: .serif))
                    .italic()
                    .foregroundStyle(Color.primaryTextColor)
                    .frame(maxWidth: .infinity, alignment: .leading)
            }
            .padding(.horizontal)
            .padding(.bottom, 10)
            
            // MARK: Scrollable Content
            ScrollView(.vertical, showsIndicators: false) {
                VStack(spacing: 20) {
                    
                    // MARK: - Kartu Ayat (Card 1)
                    VStack(spacing: 0) {
                        VStack(spacing: 4) {
                            Text(verseText)
                                .font(.system(.body, weight: .regular))
                                .foregroundColor(Color.secondaryTextColor)
                                .lineSpacing(4)
                                .multilineTextAlignment(.center)
                            
                            Text(verseReference)
                                .font(.caption)
                                .bold()
                                .foregroundColor(Color.verseTextColor)
                        }
                        .padding(20)
                        .frame(width: 286, height: 140)
                        .background(.white)
                        .cornerRadius(12)
                        .shadow(color: Color.primaryTextColor.opacity(0.1), radius: 10, x: 0, y: 10)
                        .overlay(alignment: .topTrailing) {
                            Text("“")
                                .font(.system(size: 150, weight: .bold, design: .serif))
                                .foregroundColor(Color.primaryTextColor)
                                .opacity(0.1)
                                .offset(x: 1, y: -30)
                        }
                    }

                    // MARK: - Kartu Refleksi Diri (Card 2)
                    VStack {
                        Text("'Refleksi Diri'")
                            .font(.system(.largeTitle, design: .serif))
                            .italic()
                            .foregroundColor(Color.secondaryTextColor)
                        
                        Text("Kejadian apa yang kamu alami hari ini? dan apa menurutmu makna Mazmur 118:18 pada kejadian tersebut?")
                            .font(.system(.body, weight: .regular))
                            .foregroundColor(Color.secondaryTextColor)
                            .multilineTextAlignment(.center)
                            .padding()
                    }
                    .frame(maxWidth: 286, minHeight: 200)
                    .background(Color.tertiaryTextColor)
                    .cornerRadius(12)

                    // MARK: - Input TextEditor
                    VStack(alignment: .leading, spacing: 8) {
                        ZStack(alignment: .topLeading) {
                            if reflectionText.isEmpty {
                                // Tips: bibleVerse di placeholder bisa diganti dengan variabel verseReference
                                Text("Hari ini aku merasa… Melalui \(verseReference), aku diingatkan untuk...")
                                    .font(.system(.body, weight: .thin))
                                    .foregroundColor(Color.secondaryTextColor.opacity(0.6))
                                    .italic()
                                    .padding(.horizontal, 16)
                                    .padding(.vertical, 20)
                                    .allowsHitTesting(false)
                            }
                            
                            TextEditor(text: $reflectionText)
                                .frame(height: 150)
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
            
            // MARK: Next Button (Statis di bawah)
            HStack {
                Spacer()
                Button {
                    path.append("third screen 4")
                } label: {
                    Text("Selanjutnya")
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
        .navigationTitle(Text("langkah 3 dari 5"))
    }
}

#Preview {
    ThirdScreen3(path: .constant(NavigationPath()))
}
