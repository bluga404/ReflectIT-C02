//
//  ThirdScreenPartOne.swift
//  ReflectIt
//
//  Created by Walker Valentinus Simanjuntak on 22/04/26.
//

import SwiftUI

struct ThirdScreen1: View {
    
    @Binding var path: NavigationPath
    
    var body: some View {
        VStack {
            // MARK: Title
            VStack(alignment: .leading) {
                Text("Put self in")
                    .font(.system(.largeTitle, design: .serif))
                    .fontWeight(.regular)
                    .foregroundStyle(Color.secondaryTextColor)
                    .frame(maxWidth: .infinity, alignment: .leading)
                
                Text("God's presence")
                    .font(.system(.largeTitle, design: .serif))
                    .italic()
                    .foregroundStyle(Color.primaryTextColor)
                    .frame(maxWidth: .infinity, alignment: .leading)
            }
            
            // MARK: Saat Teduh
            
            Spacer()
            
            VStack () {
                Text("'Saat Teduh'")
                    .font(.system(.largeTitle, design: .serif))
                    .italic()
                    .foregroundColor(Color.secondaryTextColor)
                
                Text("Ambil waktu sejenak untuk memejamkan mata dan berdoa, serta hadir di hadapan Tuhan, bernafas dengan perlahan dan tenangkan pikiran.")
                    .font(.system(.body, weight: .regular))
                    .foregroundColor(Color.secondaryTextColor)
                    .multilineTextAlignment(.center)
                    .padding()
            }
            .frame(maxWidth: 286, maxHeight: 267)
            .background(Color.tertiaryTextColor)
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
                        .frame(width: 242, height: 56)
                        .background(Color.primaryTextColor.gradient)
                        .cornerRadius(30)
                }
                Spacer()
            }
            .padding(.bottom, 5)

        }
        .padding(.horizontal)
        .background(Color.backgroundColor)
        .navigationTitle(Text("langkah 1 dari 5"))
    }
}

#Preview {
    ThirdScreen1(path: .constant(NavigationPath()))
}
