//
//  ThirdScreenPartThree.swift
//  ReflectIt
//
//  Created by Walker Valentinus Simanjuntak on 22/04/26.
//

import SwiftUI

struct ThirdScreen3: View {
    
    @State private var reflectionText: String = ""
    
    let verse = VerseData.verseCollection[0]
    let song = SongData.songCollection[0]
    @Binding var path: NavigationPath
    
    let guidance = GuidanceData.guidanceCollection[2]
    let vstack = VStackTitleData.vstackTitleCollection[4]
    
    var body: some View {
        VStack(spacing: 0) { // Container utama statis
            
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
            
            // MARK: Scrollable Content
            ScrollView(.vertical, showsIndicators: false) {
                VStack(spacing: 20) {
                    
                    // MARK: - Kartu Ayat (Card 1)
                    VStack(alignment: .leading, spacing: 12) {
                        Text(verse.verseDescription)
                            .font(.system(.title3, weight: .bold))
                            .foregroundColor(Color.secondaryTextColor)
                            .multilineTextAlignment(.leading)
                        
                        Text(verse.verseChapter)
                            .font(.subheadline)
                            .bold()
                            .foregroundColor(Color.verseTextColor)
                    }
                    .frame(width: 330, height: 100)
                    .background(Color.backgroundColor)
                    .cornerRadius(12)
                    .padding()

                    // MARK: - Kartu Refleksi Diri (Card 2)
                    VStack {
                        Text(guidance.title)
                            .font(.system(.largeTitle, design: .serif))
                            .italic()
                            .foregroundColor(Color.secondaryTextColor)
                        
                        Text(guidance.desc)
                            .font(.system(.body, weight: .regular))
                            .foregroundColor(Color.secondaryTextColor)
                            .multilineTextAlignment(.center)
                            .padding(.top, 3)
                    }
                    .padding()
                    .frame(maxWidth: 330, maxHeight: 267)
                    .background(Color.backgroundColor)
                    .overlay(
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(Color.gray.opacity(0.3), lineWidth: 1)
                    )

                    // MARK: - Input TextEditor
                    VStack(alignment: .leading, spacing: 8) {
                        ZStack(alignment: .topLeading) {
                            if reflectionText.isEmpty {
                                // Tips: bibleVerse di placeholder bisa diganti dengan variabel verseReference
                                Text("Hari ini aku merasa… Melalui \(verse.verseChapter), aku diingatkan untuk...")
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
                                .background(Color.gray.opacity(0.1))
                                .cornerRadius(12)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 12)
                                        .stroke(Color.gray.opacity(0.3), lineWidth: 1)
                                )
                        }
                    }
                    .frame(maxWidth: 330)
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
                        .frame(width: 330, height: 56)
                        .background(Color.primaryTextColor.gradient)
                        .cornerRadius(30)
                }
                Spacer()
            }
            .padding(.top, 10)

        }
        .padding(.horizontal)
        .background(Color.backgroundColor)
        .navigationTitle(Text(guidance.step))
    }
}

#Preview {
    ThirdScreen3(path: .constant(NavigationPath()))
}
