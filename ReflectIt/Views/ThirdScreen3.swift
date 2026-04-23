//
//  ThirdScreenPartThree.swift
//  ReflectIt
//
//  Created by Walker Valentinus Simanjuntak on 22/04/26.
//

import SwiftUI

struct ThirdScreen3: View {
    
    @Binding var savedVerseDescription: String
    @Binding var savedVerseChapter: String
    @Binding var path: NavigationPath
    @Binding var text: String
    
    let guidance = GuidanceData.guidanceCollection[2]
    let vstack = VStackTitleData.vstackTitleCollection[4]
    
    var body: some View {
        ZStack (alignment: .bottom) {
            Color.backgroundColor
                .ignoresSafeArea()
            VStack(spacing: 0) {
                
                // MARK: Title (Statis di atas)
                VStack(alignment: .leading) {
                    Spacer()
                        .frame(height: 20)
                    Text(vstack.title)
                        .font(.system(.title, design: .serif))
                        .fontWeight(.regular)
                        .foregroundStyle(Color.secondaryTextColor)
                        .frame(maxWidth: .infinity, alignment: .leading)
                    
                    Text(vstack.title2)
                        .font(.system(.title, design: .serif))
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
                        VStack(alignment: .leading, spacing: 12) {
                            Text(savedVerseDescription.isEmpty ? "(Ayat tidak ditemukan)" : savedVerseDescription)
                                .font(.system(.title3, weight: .bold))
                                .foregroundColor(Color.secondaryTextColor)
                                .multilineTextAlignment(.leading)
                            
                            Text(savedVerseChapter.isEmpty ? "(Referensi tidak ditemukan)" : savedVerseChapter)
                                .font(.subheadline)
                                .bold()
                                .foregroundColor(Color.verseTextColor)
                        }
                        .frame(width: 370)
                        .background(Color.backgroundColor)
                        .padding()
                        
                        // MARK: - Kartu Refleksi Diri (Card 2)
                        VStack {
                            Text(guidance.title)
                                .font(.system(.largeTitle, design: .serif))
                                .foregroundColor(Color.secondaryTextColor)
                            
                            Text(guidance.desc)
                                .font(.system(.body, weight: .regular))
                                .foregroundColor(Color.secondaryTextColor)
                                .multilineTextAlignment(.center)
                                .padding(.top, 3)
                        }
                        .padding()
                        .frame(maxWidth: 370, maxHeight: 267)
                        .background(Color.backgroundColor)
                        .overlay(
                            RoundedRectangle(cornerRadius: 12)
                                .stroke(Color.gray.opacity(0.3), lineWidth: 1)
                        )
                        
                        // MARK: - Input TextEditor
                        VStack(alignment: .leading, spacing: 8) {
                            ZStack(alignment: .topLeading) {
                                if text.isEmpty {
                                    // Tips: bibleVerse di placeholder bisa diganti dengan variabel verseReference
                                    Text("Hari ini aku merasa… Melalui ayat tersebut, aku diingatkan untuk...")
                                        .font(.system(.body, weight: .thin))
                                        .foregroundColor(Color.secondaryTextColor.opacity(0.6))
                                        .italic()
                                        .padding(.horizontal, 16)
                                        .padding(.vertical, 20)
                                        .allowsHitTesting(false)
                                }
                                
                                TextEditor(text: $text)
                                    .frame(height: 150)
                                    .padding(12)
                                    .scrollContentBackground(.hidden)
                                    .background(Color.gray.opacity(0.1))
                                    .cornerRadius(12)
                                    .tint(Color.primaryTextColor)
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 12)
                                            .stroke(Color.gray.opacity(0.3), lineWidth: 1)
                                    )
                            }
                        }
                        .frame(maxWidth: 370)
                    }
                    .padding(.vertical)
                    .frame(maxWidth: .infinity)
                }
                .onTapGesture {
                    hideKeyboard()
                }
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
                        .frame(width: 370, height: 56)
                        .background(Color.primaryTextColor.gradient)
                        .cornerRadius(30)
                }
                Spacer()
            }
            .padding(.top, 10)
            .padding(.bottom, 5)
            .navigationTitle(Text(guidance.step))
        }
    }
}

#Preview {
    ThirdScreen3(savedVerseDescription: .constant(""), savedVerseChapter: .constant(""), path: .constant(NavigationPath()), text: .constant(""))
}
