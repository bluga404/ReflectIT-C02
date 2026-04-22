//
//  ThirdScreenPartOne.swift
//  ReflectIt
//
//  Created by Walker Valentinus Simanjuntak on 22/04/26.
//

import SwiftUI

struct ThirdScreen1: View {
    
    @Binding var path: NavigationPath
    
    // static tinggal panggil tipe data GuidanceData
    // kalau tidak pakai static, kita harus panggil objecnya dulu pakai GuidanceData()
    let guidance = GuidanceData.guidanceCollection[0]
    let vstack = VStackTitleData.vstackTitleCollection[2]
    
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
            
            // MARK: Saat Teduh
            VStack () {
                Text(guidance.title)
                    .font(.system(.largeTitle, design: .serif))
                    .italic()
                    .foregroundColor(Color.secondaryTextColor)
                
                Text(guidance.desc)
                    .font(.system(.body, weight: .regular))
                    .foregroundColor(Color.secondaryTextColor)
                    .multilineTextAlignment(.center)
                    .padding()
            }
            .frame(maxWidth: 330, maxHeight: 267)
            .background(Color.backgroundColor)
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(Color.gray.opacity(0.3), lineWidth: 1)
            )
            .cornerRadius(12)
            
            Spacer()
            

            // MARK: Next Button
            HStack {
                Spacer()
                Button {
                    path.append("third screen 2")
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
            .padding(.bottom, 5)

        }
        .padding(.horizontal)
        .background(Color.backgroundColor)
        .navigationTitle(Text(guidance.step))
    }
}

#Preview {
    ThirdScreen1(path: .constant(NavigationPath()))
}
