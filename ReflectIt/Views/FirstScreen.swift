//
//  FirstScreen.swift
//  ReflectIt
//
//  Created by Walker Valentinus Simanjuntak on 11/04/26.
//

import SwiftUI

// MARK: - FirstScreen

/// The home screen and the root of the app's navigation stack.
///
/// `FirstScreen` serves two purposes:
/// 1. **History list** — displays all saved reflections as tappable
///    ``JournalHistoryCardView`` cards, newest first.
/// 2. **Navigation root** — owns the single `NavigationStack` (with a
///    `NavigationPath`) that the entire 3-screen flow lives inside.
///
/// ## Navigation ownership
/// Because `FirstScreen` owns the `NavigationPath`, it can register a
/// `dismissToRoot` environment action that resets the path to empty.
/// ``ThirdScreen`` calls this action when the user taps "Selesai",
/// jumping directly back here without stopping at ``SecondScreen``.
///
/// ## Empty state
/// When no reflections have been saved yet, an italicised placeholder
/// message is shown to invite the user to start their first reflection.
struct FirstScreen: View {

    // MARK: - Environment

    /// The shared store injected from ``ReflectItApp``.
    ///
    /// `FirstScreen` reads `journalStore.journals` to decide whether to
    /// show the empty-state placeholder or the list of history cards.
    /// Because `JournalStore` is `@Observable`, SwiftUI automatically
    /// re-renders this view whenever a new entry is appended.
    @Environment(JournalStore.self) private var journalStore

    /// The current color scheme (light or dark) provided by the system.
    ///
    /// Used to adapt the "ReflecIT" title color so it remains legible
    /// against any background:
    /// - **Light mode** → `.black`
    /// - **Dark mode** → `.white`

    // MARK: - Navigation state

    /// The path that backs the app's single `NavigationStack`.
    ///
    /// Pushing a `NavigationLink` destination appends to this path.
    /// Setting it to `NavigationPath()` (empty) pops every pushed view,
    /// returning the user to this root screen — this is how the
    /// `dismissToRoot` environment action works.
    @State private var navigationPath = NavigationPath()

    // MARK: - Body

    var body: some View {

        // MARK: Navigation Stack
        // All three screens (First → Second → Third) live inside this
        // single NavigationStack. Using a path binding lets us reset
        // the entire stack programmatically from any descendant view.
        NavigationStack(path: $navigationPath) {
            VStack {

                // Top spacing to clear the status bar area.
                Spacer()
                    .frame(height: 20)

                // MARK: Title
                VStack(alignment: .leading) {
                    Text("ReflecIT")
                        .font(.system(.largeTitle, design: .rounded))
                        .fontWeight(.bold)
                        .foregroundStyle(.primary)
                        .frame(maxWidth: .infinity, alignment: .leading)
                }

                // MARK: Reflection History
                // Conditionally show either an empty-state message or
                // the scrollable list of past reflection cards.
                if journalStore.journals.isEmpty {

                    // Empty state — no reflections saved yet.
                    VStack {
                        Spacer()
                        Text("Belum ada refleksi\nMari bicara pada-Nya")
                            .font(.body)
                            .italic()
                            .foregroundColor(Color.gray)
                            .multilineTextAlignment(.center)
                        Spacer()
                    }

                } else {

                    // Populated state — render one card per saved entry.
                    // `.reversed()` puts the most recent entry at the top.
                    // `LazyVStack` defers rendering off-screen cards,
                    // keeping scrolling smooth for large lists.
                    ScrollView {
                        LazyVStack(spacing: 12) {
                            ForEach(journalStore.journals.reversed()) { item in
                                JournalHistoryCardView(item: item)
                            }
                        }
                        .padding(.vertical, 8)
                    }
                }

                // MARK: Add Reflection Button
                // Floating "+" button in the bottom-right corner.
                // Tapping it pushes SecondScreen onto the navigation stack,
                // starting a new reflection flow.
                HStack {
                    Spacer()
                    NavigationLink {
                        SecondScreen()
                    } label: {
                        Image(systemName: "plus")
                            .foregroundColor(.white)
                            .font(.title2.bold())
                            .frame(width: 41, height: 41)
                            .background(Color.primaryButtonAndText.gradient)
                            .clipShape(RoundedRectangle(cornerRadius: 20))
                            .shadow(radius: 1)
                    }
                }
                .padding(.trailing, 20)

            }
            .padding(.horizontal)
        }
        // Inject the dismissToRoot action into the environment.
        // Any descendant view that reads @Environment(\.dismissToRoot)
        // and calls it will reset navigationPath to empty, popping
        // every pushed screen and returning here instantly.
        .environment(\.dismissToRoot) { navigationPath = NavigationPath() }
    }
}

#Preview {
    FirstScreen()
        .environment(JournalStore())
}
