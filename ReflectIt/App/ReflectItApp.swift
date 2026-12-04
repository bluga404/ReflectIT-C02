//
//  ReflectItApp.swift
//  ReflectIt
//
//  Created by Walker Valentinus Simanjuntak on 09/04/26.
//

import SwiftUI
import SwiftData

@main
struct ReflectItApp: App {
    var body: some Scene {
        WindowGroup {
            HomeScreen()
                // The color palette is designed for light mode only.
                // Remove this once dark mode colors exist.
                .preferredColorScheme(.light)
        }
        .modelContainer(for: JournalModel.self)
    }
}
