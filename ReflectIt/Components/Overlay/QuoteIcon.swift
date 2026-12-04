//
//  QuoteIcon.swift
//  ReflectIt
//
//  Faint decorative icon used in the corners of the overlay cards.
//

import SwiftUI

struct QuoteIcon: View {
    let name: String

    var body: some View {
        Image(systemName: name)
            .resizable()
            .scaledToFit()
            .frame(width: 30, height: 30)
            .foregroundColor(.primaryTextColor)
            .opacity(0.1)
            .accessibilityHidden(true)
    }
}
