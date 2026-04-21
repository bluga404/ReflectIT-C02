//
//  ThirdScreen.swift
//  ReflectIt
//
//  Created by Walker Valentinus Simanjuntak on 21/04/26.
//

import SwiftUI

struct ThirdScreen: View {
    
    // MARK: - Sample Data
    let verseText = "Lebih Baik Berlindung pada Tuhan, daripada percaya kepada manusia."
    let verseReference = "Mazmur 118:18"
    let songTitle = "Pelangi Kasihmu"
    let artistName = "Penyanyi"
    let callToActionText = "Luangkan waktumu sejenak untuk melakukan refleksi dari perasaanmu hari ini"
    
    @Binding var path: NavigationPath
    
    var body: some View {
        VStack {
            // MARK: Title
            VStack(alignment: .leading) {
                Text("Bahan Refleksi")
                    .font(.system(.largeTitle, design: .serif))
                    .fontWeight(.regular)
                    .foregroundStyle(Color.secondaryTextColor)
                    .frame(maxWidth: .infinity, alignment: .leading)
                
                Text("Untukmu")
                    .font(.system(.largeTitle, design: .serif))
                    .italic()
                    .foregroundStyle(Color.primaryTextColor)
                    .frame(maxWidth: .infinity, alignment: .leading)
            }
            
            // MARK: Verse and Song Card
            
            VStack(spacing: 24) {
                // MARK: Verse
                VStack(spacing: 0) {
                    VStack(spacing: 4) {
                        Text(verseText)
                            .font(.system(.title3, weight: .regular))
                            .foregroundColor(Color.secondaryTextColor)
                            .lineSpacing(4)
                            .multilineTextAlignment(.center)
                        
                        Text(verseReference)
                            .font(.subheadline)
                            .bold()
                            .foregroundColor(Color.verseTextColor)
                    }
                    .padding(20)
                    .frame(width: 278, height: 200)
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
                
                
                // MARK: Song
                VStack(spacing: 12) {
                    
                    HStack {
                        Text("Rekomendasi Lagu")
                            .font(.system(.caption, weight: .bold))
                            .foregroundColor(Color.secondaryTextColor)
                            .opacity(0.5)
                        Spacer()
                        Image(systemName: "music.note")
                            .foregroundColor(Color.secondaryTextColor)
                        
                            .opacity(0.5)
                    }
                    
                    VStack (alignment: .leading, spacing: 10) {
                        Text(songTitle)
                            .font(.system(.title3, weight: .regular))
                            .foregroundColor(Color.secondaryTextColor)
                        
                        Text(artistName)
                            .font(.system(.body, weight: .regular))
                            .foregroundColor(Color.secondaryTextColor)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                }
                .padding(20)
                .frame(width: 278, height: 124)
                .background(Color.tertiaryTextColor)
                .cornerRadius(12)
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
                    .frame(width: 278, height: 230)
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
