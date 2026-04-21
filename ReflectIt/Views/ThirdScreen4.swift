//
//  ThirdScreen4.swift
//  ReflectIt
//
//  Created by Walker Valentinus Simanjuntak on 22/04/26.
//

import SwiftUI

struct ThirdScreen4: View {
    
    @State private var selfCorrectionText: String = ""
    @Binding var path: NavigationPath
    
    var body: some View {
        VStack(spacing: 0) { // Container utama statis
            
            // MARK: Title (Statis di atas)
            VStack(alignment: .leading) {
                Text("Attend to")
                    .font(.system(.largeTitle, design: .serif))
                    .fontWeight(.regular)
                    .foregroundStyle(Color.secondaryTextColor)
                    .frame(maxWidth: .infinity, alignment: .leading)
                
                Text("daily shortcomings")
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
                    
                    // MARK: Pengakuan Diri Card
                    VStack {
                        Text("'Pengakuan Diri'")
                            .font(.system(.largeTitle, design: .serif))
                            .italic()
                            .foregroundColor(Color.secondaryTextColor)
                        
                        Text("Apa kekurangan atau kesalahan dari hari ini yang ingin kamu perbaiki atau atasi di hari esok?")
                            .font(.system(.body, weight: .regular))
                            .foregroundColor(Color.secondaryTextColor)
                            .multilineTextAlignment(.center)
                            .padding()
                    }
                    .frame(maxWidth: 286, minHeight: 200) // minHeight agar fleksibel jika teks panjang
                    .background(Color.tertiaryTextColor)
                    .cornerRadius(12)
                    
                    // MARK: Input Section
                    VStack(alignment: .leading, spacing: 8) {
                        ZStack(alignment: .topLeading) {
                            if selfCorrectionText.isEmpty {
                                Text("Aku merasa terlalu cepat puas/senang/sedih.. Harusnya aku…")
                                    .font(.system(.body, weight: .thin))
                                    .foregroundColor(Color.secondaryTextColor.opacity(0.6))
                                    .italic()
                                    .padding(.horizontal, 16)
                                    .padding(.vertical, 20)
                                    .allowsHitTesting(false)
                            }
                            
                            TextEditor(text: $selfCorrectionText)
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
            
            // MARK: Next Button (Statis di bawah)
            HStack {
                Spacer()
                Button {
                    path.append("third screen 5")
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
        .navigationTitle(Text("langkah 4 dari 5"))
    }
}

#Preview {
    ThirdScreen4(path: .constant(NavigationPath()))
}
