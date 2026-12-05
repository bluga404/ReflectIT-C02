//
//  PrivacyPolicyLink.swift
//  ReflectIT
//
//  Link to the privacy policy. Apple requires this link inside the app.
//

import SwiftUI

struct PrivacyPolicyLink: View {

    /// Public page of the Indonesian policy (GitHub Pages).
    /// If you move the page, change the address here only.
    static let url = URL(string: "https://bluga404.github.io/ReflectIT-C02/PRIVACY_POLICY_ID")!

    var body: some View {
        Link(destination: Self.url) {
            Label("Kebijakan Privasi", systemImage: "lock.shield")
                .font(.footnote)
                .foregroundColor(.primaryTextColor)
        }
    }
}

#Preview {
    PrivacyPolicyLink()
}
