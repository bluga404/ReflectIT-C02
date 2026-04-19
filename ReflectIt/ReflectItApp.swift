//
//  ReflectItApp.swift
//  ReflectIt
//
//  Created by Walker Valentinus Simanjuntak on 09/04/26.
//

import SwiftUI

/// The app entry point, declared with `@main`.
///
/// `ReflectItApp` has one responsibility: create the shared ``JournalStore``
/// and inject it into the SwiftUI environment so that every view in the
/// hierarchy — ``FirstScreen``, ``ThirdScreen``, and anything in between —
/// can read and write journal data without prop-drilling.
///
/// The store is declared as `@State` here so that SwiftUI owns its
/// lifetime and keeps it alive for the entire session.
@main
struct ReflectItApp: App {

    /// The single shared store that holds all saved reflection entries.
    ///
    /// Declared with `@State` so SwiftUI manages the object's lifetime.
    /// Injected into the environment via `.environment(journalStore)`
    /// so child views can access it with `@Environment(JournalStore.self)`.
    @State private var journalStore = JournalStore()

    var body: some Scene {
        WindowGroup {
            ContentView()
                // Make JournalStore available to the entire view hierarchy.
                .environment(journalStore)
        }
    }
}
