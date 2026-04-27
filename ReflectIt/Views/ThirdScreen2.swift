//
//  ThirdScreenPartTwo.swift
//  ReflectIt
//
//  Created by Walker Valentinus Simanjuntak on 22/04/26.
//

import SwiftUI

struct ThirdScreen2: View {
    
    @Binding var path: NavigationPath
    @Binding var draft: JournalDraft
    
    let guidance = GuidanceData.guidanceCollection[1]
    let vstack = VStackTitleData.vstackTitleCollection[3]
    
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
                    VStack(spacing: 24) {
                        // MARK: Ucapan Syukur Card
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
                        .cornerRadius(12)
                        
                        // MARK: Input Section
                        VStack(alignment: .leading, spacing: 8) {
                            ZStack(alignment: .topLeading) {
                                if draft.gratitudeText.isEmpty {
                                    Text("Aku ingin berterima kasih kepada-Mu karena hari ini Engkau telah..")
                                        .font(.system(.body, weight: .thin))
                                        .foregroundColor(Color.secondaryTextColor.opacity(0.6))
                                        .italic()
                                        .padding(.horizontal, 16)
                                        .padding(.vertical, 20)
                                        .allowsHitTesting(false)
                                }
                                
                                TextEditor(text: $draft.gratitudeText)
                                    .frame(height: 300)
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
                .navigationBarBackButtonHidden(true)
                .toolbar {
                    ToolbarItem(placement: .topBarLeading) {
                        Button {
                            path.removeLast()
                        } label: {
                            Image(systemName: "chevron.left")
                                .foregroundStyle(Color.primaryTextColor)
                        }
                    }
                }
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
    ThirdScreen2(path: .constant(NavigationPath()), draft: .constant(JournalDraft()))
}
