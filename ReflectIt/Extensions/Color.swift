//
//  Color.swift
//  ReflectIt
//
//  Created by Walker Valentinus Simanjuntak on 17/04/26.
//

import SwiftUI

// MARK: - App Color Palette

/// Extends SwiftUI's `Color` with the fixed brand colors used throughout ReflectIt.
///
/// All colors are defined as exact RGB values so they remain consistent
/// regardless of the device's display calibration or Dark Mode setting.
/// Using named static properties instead of raw hex literals keeps every
/// view in sync: changing a value here updates the entire app instantly.
extension Color {

    /// The primary brand color — a vivid blue used for main buttons,
    /// navigation links, accent bars in history cards, and icon tints.
    ///
    /// RGB: `0, 92, 255`
    static let primaryButtonAndText = Color(
        red: 0 / 255,
        green: 92 / 255,
        blue: 255 / 255
    )

    /// A slightly lighter blue used for secondary UI elements such as
    /// `TextField` border strokes and supporting accents.
    ///
    /// RGB: `51, 124, 255`
    static let secondaryButtonAndText = Color(
        red: 51 / 255,
        green: 124 / 255,
        blue: 255 / 255
    )

    /// The lightest blue in the palette, reserved for tertiary or
    /// background-tint uses where a subtle brand presence is needed.
    ///
    /// RGB: `152, 189, 255`
    static let tertiaryButtonAndText = Color(
        red: 152 / 255,
        green: 189 / 255,
        blue: 255 / 255
    )
}
