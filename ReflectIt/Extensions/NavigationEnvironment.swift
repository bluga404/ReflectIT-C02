//
//  NavigationEnvironment.swift
//  ReflectIt
//
//  Created by Walker Valentinus Simanjuntak on 26/04/26.
//

import SwiftUI

// MARK: - DismissToRoot Environment Action

/// A private `EnvironmentKey` that stores a zero-argument closure
/// used to pop the entire navigation stack back to its root view.
///
/// The key's default value is a no-op closure so that any view that
/// reads `\.dismissToRoot` without an explicit value set above it in
/// the hierarchy will simply do nothing — avoiding crashes.
private struct DismissToRootKey: EnvironmentKey {
    static let defaultValue: () -> Void = {}
}

extension EnvironmentValues {

    /// An action closure that, when called, pops every pushed view in
    /// the navigation stack and returns the user to ``FirstScreen``.
    ///
    /// ## How it works
    /// ``FirstScreen`` owns a `NavigationPath` and passes a closure that
    /// resets it to `NavigationPath()` (empty) into the environment:
    ///
    /// ```swift
    /// NavigationStack(path: $navigationPath) { ... }
    ///     .environment(\.dismissToRoot) { navigationPath = NavigationPath() }
    /// ```
    ///
    /// Any descendant view — no matter how deep — can then call it
    /// without needing a binding passed down through every layer:
    ///
    /// ```swift
    /// @Environment(\.dismissToRoot) private var dismissToRoot
    ///
    /// Button("Selesai") { dismissToRoot() }
    /// ```
    ///
    /// This is used by ``ThirdScreen`` so that tapping "Selesai" jumps
    /// directly back to ``FirstScreen``, skipping ``SecondScreen``.
    var dismissToRoot: () -> Void {
        get { self[DismissToRootKey.self] }
        set { self[DismissToRootKey.self] = newValue }
    }
}
