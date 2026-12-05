//
//  HeartbeatGlow.swift
//  ReflectIT
//
//  The soft light on "Saat Teduh" (DECISIONS.md, 19).
//  It pulses like a slow heartbeat, in the color of the feeling that was picked.
//  The words sit under it. With Reduce Motion it stays still.
//

import SwiftUI

struct HeartbeatGlow: View {
    /// Color of the picked feeling.
    let color: Color

    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @ScaledMetric(relativeTo: .largeTitle) private var size: CGFloat = 88

    private var diameter: CGFloat { min(size, 120) }

    var body: some View {
        VStack(spacing: 10) {
            ZStack {
                if reduceMotion {
                    light(values: Pulse())
                } else {
                    KeyframeAnimator(initialValue: Pulse(), repeating: true) { values in
                        light(values: values)
                    } keyframes: { _ in
                        // "lub-dub", then a long rest. One beat is 2.4 seconds.
                        KeyframeTrack(\.scale) {
                            CubicKeyframe(1.16, duration: 0.25)
                            CubicKeyframe(1.0, duration: 0.25)
                            CubicKeyframe(1.09, duration: 0.2)
                            CubicKeyframe(1.0, duration: 0.3)
                            CubicKeyframe(1.0, duration: 1.4)
                        }
                        KeyframeTrack(\.glow) {
                            CubicKeyframe(1.0, duration: 0.25)
                            CubicKeyframe(0.55, duration: 0.25)
                            CubicKeyframe(0.8, duration: 0.2)
                            CubicKeyframe(0.55, duration: 0.3)
                            CubicKeyframe(0.55, duration: 1.4)
                        }
                        // A ring that spreads out after the first beat.
                        KeyframeTrack(\.ringScale) {
                            LinearKeyframe(0.7, duration: 0.01)
                            CubicKeyframe(1.6, duration: 1.1)
                        }
                        KeyframeTrack(\.ringOpacity) {
                            LinearKeyframe(0.5, duration: 0.01)
                            CubicKeyframe(0, duration: 1.1)
                        }
                    }
                }
            }
            .frame(width: diameter * 1.5, height: diameter * 1.2)
            .accessibilityHidden(true)

            Text("Tarik napas… hembuskan…")
                .appText(.journal)
                .foregroundColor(.primaryTextColor)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
        // Room above, so the spreading ring does not touch the card.
        .padding(.top, 14)
    }

    private struct Pulse {
        var scale: CGFloat = 1
        var glow: Double = 0.55
        var ringScale: CGFloat = 0.7
        var ringOpacity: Double = 0
    }

    private func light(values: Pulse) -> some View {
        ZStack {
            Circle()
                .stroke(color, lineWidth: 2)
                .frame(width: diameter, height: diameter)
                .scaleEffect(values.ringScale)
                .opacity(values.ringOpacity)

            Circle()
                .fill(
                    RadialGradient(
                        colors: [color.opacity(0.9), color.opacity(0.4), color.opacity(0)],
                        center: .center,
                        startRadius: 0,
                        endRadius: diameter * 0.75
                    )
                )
                .frame(width: diameter * 1.5, height: diameter * 1.5)
                .opacity(values.glow)
                .scaleEffect(values.scale)

            Circle()
                .fill(
                    LinearGradient(colors: [color.opacity(0.9), color], startPoint: .top, endPoint: .bottom)
                )
                .frame(width: diameter * 0.5, height: diameter * 0.5)
                .scaleEffect(values.scale)
        }
    }
}

#Preview {
    HeartbeatGlow(color: .faceSedih)
        .padding()
        .background(ScreenBackground(tint: Color.faceSedih.opacity(0.45)))
}
