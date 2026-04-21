//
//  ThirdScreenPartTwo.swift
//  ReflectIt
//
//  Created by Walker Valentinus Simanjuntak on 22/04/26.
//

import SwiftUI

struct ThirdScreen2: View {
    
    @State private var gratitudeText: String = ""
    @Binding var path: NavigationPath
    
    var body: some View {
        VStack(spacing: 0) {
            // MARK: Title (Statis di atas)
            VStack(alignment: .leading) {
                Text("Give thanks")
                    .font(.system(.largeTitle, design: .serif))
                    .fontWeight(.regular)
                    .foregroundStyle(Color.secondaryTextColor)
                    .frame(maxWidth: .infinity, alignment: .leading)
                
                Text("to God")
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
                    // MARK: Ucapan Syukur Card
                    VStack {
                        Text("'Ucapan Syukur'")
                            .font(.system(.largeTitle, design: .serif))
                            .italic()
                            .foregroundColor(Color.secondaryTextColor)
                        
                        Text("Hal baik apa yang terjadi hari ini dan apa yang ingin kamu syukuri dari hal tersebut?")
                            .font(.system(.body, weight: .regular))
                            .foregroundColor(Color.secondaryTextColor)
                            .multilineTextAlignment(.center)
                            .padding()
                    }
                    .frame(maxWidth: 286, minHeight: 200) // Gunakan minHeight agar fleksibel
                    .background(Color.tertiaryTextColor)
                    .cornerRadius(12)
                    
                    // MARK: Input Section
                    VStack(alignment: .leading, spacing: 8) {
                        ZStack(alignment: .topLeading) {
                            if gratitudeText.isEmpty {
                                Text("Aku ingin berterima kasih kepada-Mu karena hari ini Engkau telah..")
                                    .font(.system(.body, weight: .thin))
                                    .foregroundColor(Color.secondaryTextColor.opacity(0.6))
                                    .italic()
                                    .padding(.horizontal, 16)
                                    .padding(.vertical, 20)
                                    .allowsHitTesting(false)
                            }
                            
                            TextEditor(text: $gratitudeText)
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
                    path.append("third screen 3")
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
        .background(Color.backgroundColor)
        .navigationTitle(Text("langkah 2 dari 5"))
    }
}

#Preview {
    ThirdScreen2(path: .constant(NavigationPath()))
}
