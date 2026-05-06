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
        }
        .modelContainer(for: JournalModel.self)
    }
}
