//
//  ThirdScreen.swift
//  ReflectIt
//
//  Created by Walker Valentinus Simanjuntak on 21/04/26.
//

import SwiftUI

struct ThirdScreen: View {
    
    // MARK: - Sample Data
    let verse = VerseData.verseCollection[0]
    let song = SongData.songCollection[0]
    
    let callToActionText = "Luangkan waktumu sejenak untuk melakukan refleksi dari perasaanmu hari ini"
    
    let vstack = VStackTitleData.vstackTitleCollection[1]
    
    @Binding var path: NavigationPath
    
    var body: some View {
        VStack {
            // MARK: Title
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
            
            // MARK: Verse and Song Card
            
            VStack(spacing: 24) {
                // MARK: Verse
                VStack(spacing: 0) {
                    VStack(alignment: .leading, spacing: 12) {
                        Text(verse.verseDescription)
                            .font(.system(.title3, weight: .bold))
                            .foregroundColor(Color.secondaryTextColor)
                            .multilineTextAlignment(.leading)
                        
                        Text(verse.verseChapter)
                            .font(.subheadline)
                            .bold()
                            .foregroundColor(Color.verseTextColor)
                        
                        Divider()
                            .padding(.horizontal, 0)
                            .opacity(0.9)
                        
                        VStack(alignment: .leading, spacing: 12) {
                            Text("Lagu Rekomendasi")
                                .font(.system(.body, weight: .regular))
                                .foregroundColor(Color.secondaryTextColor)
                            
                            Text(song.songTitle)
                                .font(.system(.title3, weight: .bold))
                                .foregroundColor(Color.secondaryTextColor)
                            
                            Text(song.songArtist)
                                .font(.system(.body, weight: .regular))
                                .foregroundColor(Color.secondaryTextColor)
                        }
                    }
                    .frame(width: 330, height: 350)
                    .background(Color.backgroundColor)
                    .cornerRadius(12)
                    .overlay(alignment: .topLeading) {
                        Image(systemName: "quote.opening")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 60, height: 60)
                            .foregroundColor(Color.primaryTextColor)
                            .opacity(0.1)
                            .offset(x: -10, y: 20)
                    }
                    .overlay(alignment: .bottomTrailing) {
                        Image(systemName: "quote.closing")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 60, height: 60)
                            .foregroundColor(Color.primaryTextColor)
                            .opacity(0.1)
                            .offset(x: -10, y: -70)
                    }
                }
            }
            

            // MARK: Start Reflection Button
            VStack {
                Button {
                    path.append("third screen 1")
                } label: {
                    VStack (spacing: 30){
                        Text("Luangkan waktumu sejenak untuk melakukan refleksi dari perasaanmu hari ini")
                            .font(.system(.headline, design: .serif))
                            .fontWeight(.regular)
                            .foregroundColor(Color.tertiaryTextColor)
                            .multilineTextAlignment(.center)
                            .lineSpacing(4)
                        
                    HStack {
                            Text("Mulai Refleksi")
                                .fontWeight(.semibold)
                            Image(systemName: "arrow.right")
                        }
                        .font(.headline)
                        .foregroundColor(Color.primaryTextColor)
                        .frame(maxWidth: .infinity)
                        .frame(height: 40)
                        .background(Color.white)
                        .cornerRadius(30)
                    }
                    .padding(30)
                    .frame(width: 330, height: 200)
                    .background(Color.primaryTextColor.gradient)
                    .cornerRadius(30)
                }
                Spacer()
            }
            .padding(20)
        }
        .padding(.horizontal)
        .background(Color.backgroundColor)
    }
}

#Preview {
    ThirdScreen(path: .constant(NavigationPath()))
}
