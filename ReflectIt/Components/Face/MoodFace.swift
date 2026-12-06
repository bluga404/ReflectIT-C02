//
//  MoodFace.swift
//  ReflectIT
//
//  The friendly face. Drawn in code, so it scales with any size.
//  It is decoration only: the feeling is always also written as text.
//

import SwiftUI

enum FaceExpression {
    /// Eyes closed, resting. Used on the home screen.
    case calm
    /// Eyes open, no feeling picked yet.
    case neutral
    case happy
    case sad
    case scared
    case mad
}

struct MoodFace: View {
    let expression: FaceExpression
    let color: Color
    var size: CGFloat = 120
    /// Optional ring around the face, for example the app's main color.
    var outline: Color? = nil

    var body: some View {
        ZStack {
            Circle()
                .fill(
                    LinearGradient(
                        colors: [color.opacity(0.85), color],
                        startPoint: .top,
                        endPoint: .bottom
                    )
                )
                .shadow(color: color.opacity(0.35), radius: size * 0.08, y: size * 0.04)

            if let outline {
                Circle().strokeBorder(outline, lineWidth: max(2, size * 0.028))
            }

            features
        }
        .frame(width: size, height: size)
        .animation(.easeInOut(duration: 0.35), value: color)
        .accessibilityHidden(true)
    }

    private var line: CGFloat { size * 0.045 }
    private var ink: Color { Color(hex: 0x1A2128) }

    @ViewBuilder
    private var features: some View {
        Group {
            switch expression {
            case .calm:
                FaceShape.closedEyes.stroke(ink, style: .init(lineWidth: line, lineCap: .round))
                FaceShape.mouth(curve: 0.05, width: 0.14).stroke(ink, style: .init(lineWidth: line, lineCap: .round))
            case .neutral:
                FaceShape.eyes(radius: 0.055).fill(ink)
                FaceShape.mouth(curve: 0.04, width: 0.12).stroke(ink, style: .init(lineWidth: line, lineCap: .round))
            case .happy:
                FaceShape.eyes(radius: 0.055).fill(ink)
                FaceShape.mouth(curve: 0.16, width: 0.2).stroke(ink, style: .init(lineWidth: line, lineCap: .round))
                FaceShape.cheeks.fill(Color(hex: 0xF08A6C).opacity(0.4))
            case .sad:
                FaceShape.eyes(radius: 0.055).fill(ink)
                FaceShape.mouth(curve: -0.12, width: 0.16, y: 0.7).stroke(ink, style: .init(lineWidth: line, lineCap: .round))
            case .scared:
                FaceShape.eyes(radius: 0.058, y: 0.45).fill(ink)
                FaceShape.worriedBrows.stroke(ink, style: .init(lineWidth: line, lineCap: .round))
                FaceShape.tremblingMouth.stroke(ink, style: .init(lineWidth: line, lineCap: .round, lineJoin: .round))
                FaceShape.sweatDrop.fill(Color.white.opacity(0.75))
            case .mad:
                FaceShape.eyes(radius: 0.05, y: 0.44).fill(ink)
                FaceShape.brows.stroke(ink, style: .init(lineWidth: line, lineCap: .round))
                FaceShape.mouth(curve: -0.04, width: 0.14, y: 0.7).stroke(ink, style: .init(lineWidth: line, lineCap: .round))
            }
        }
        .transition(.opacity)
        .id(expression)
    }
}

/// Little drawing helpers. All numbers are fractions of the face size.
private struct FaceShape: Shape {
    let draw: (CGRect) -> Path

    func path(in rect: CGRect) -> Path { draw(rect) }

    static func eyes(radius: CGFloat, y: CGFloat = 0.42) -> FaceShape {
        FaceShape { r in
            var p = Path()
            for x in [0.31, 0.69] {
                let d = r.width * radius * 2
                p.addEllipse(in: CGRect(
                    x: r.minX + r.width * x - d / 2,
                    y: r.minY + r.height * y - d / 2,
                    width: d, height: d))
            }
            return p
        }
    }

    static let closedEyes = FaceShape { r in
        var p = Path()
        for x in [0.31, 0.69] {
            let cx = r.minX + r.width * x
            let y = r.minY + r.height * 0.43
            let half = r.width * 0.08
            p.move(to: CGPoint(x: cx - half, y: y))
            p.addQuadCurve(to: CGPoint(x: cx + half, y: y),
                           control: CGPoint(x: cx, y: y + r.height * 0.09))
        }
        return p
    }

    /// `curve` > 0 is a smile, < 0 is a frown.
    static func mouth(curve: CGFloat, width: CGFloat, y: CGFloat = 0.64) -> FaceShape {
        FaceShape { r in
            var p = Path()
            let cy = r.minY + r.height * y
            p.move(to: CGPoint(x: r.midX - r.width * width, y: cy))
            p.addQuadCurve(to: CGPoint(x: r.midX + r.width * width, y: cy),
                           control: CGPoint(x: r.midX, y: cy + r.height * curve * 2))
            return p
        }
    }

    /// Inner ends raised: a worried look.
    static let worriedBrows = FaceShape { r in
        var p = Path()
        p.move(to: CGPoint(x: r.minX + r.width * 0.2, y: r.minY + r.height * 0.37))
        p.addLine(to: CGPoint(x: r.minX + r.width * 0.4, y: r.minY + r.height * 0.3))
        p.move(to: CGPoint(x: r.minX + r.width * 0.8, y: r.minY + r.height * 0.37))
        p.addLine(to: CGPoint(x: r.minX + r.width * 0.6, y: r.minY + r.height * 0.3))
        return p
    }

    /// A wavy line, like a shaking mouth.
    static let tremblingMouth = FaceShape { r in
        var p = Path()
        let y = r.minY + r.height * 0.7
        p.move(to: CGPoint(x: r.minX + r.width * 0.33, y: y))
        p.addQuadCurve(to: CGPoint(x: r.minX + r.width * 0.5, y: y),
                       control: CGPoint(x: r.minX + r.width * 0.415, y: y - r.height * 0.06))
        p.addQuadCurve(to: CGPoint(x: r.minX + r.width * 0.67, y: y),
                       control: CGPoint(x: r.minX + r.width * 0.585, y: y + r.height * 0.06))
        return p
    }

    /// A small drop at the temple: nervous sweat.
    static let sweatDrop = FaceShape { r in
        var p = Path()
        let cx = r.minX + r.width * 0.84
        let top = r.minY + r.height * 0.2
        p.move(to: CGPoint(x: cx, y: top))
        p.addQuadCurve(to: CGPoint(x: cx - r.width * 0.035, y: top + r.height * 0.1),
                       control: CGPoint(x: cx - r.width * 0.045, y: top + r.height * 0.05))
        p.addQuadCurve(to: CGPoint(x: cx + r.width * 0.035, y: top + r.height * 0.1),
                       control: CGPoint(x: cx, y: top + r.height * 0.15))
        p.addQuadCurve(to: CGPoint(x: cx, y: top),
                       control: CGPoint(x: cx + r.width * 0.045, y: top + r.height * 0.05))
        return p
    }

    static let brows = FaceShape { r in
        var p = Path()
        p.move(to: CGPoint(x: r.minX + r.width * 0.2, y: r.minY + r.height * 0.3))
        p.addLine(to: CGPoint(x: r.minX + r.width * 0.4, y: r.minY + r.height * 0.36))
        p.move(to: CGPoint(x: r.minX + r.width * 0.8, y: r.minY + r.height * 0.3))
        p.addLine(to: CGPoint(x: r.minX + r.width * 0.6, y: r.minY + r.height * 0.36))
        return p
    }

    static let cheeks = FaceShape { r in
        var p = Path()
        for x in [0.19, 0.81] {
            p.addEllipse(in: CGRect(
                x: r.minX + r.width * (x - 0.07),
                y: r.minY + r.height * 0.55,
                width: r.width * 0.14,
                height: r.height * 0.08))
        }
        return p
    }
}

#Preview("All faces") {
    VStack(spacing: 16) {
        HStack(spacing: 16) {
            MoodFace(expression: .calm, color: .faceCalm, size: 90)
            MoodFace(expression: .neutral, color: .faceCalm, size: 90)
            MoodFace(expression: .happy, color: .faceSenang, size: 90)
        }
        HStack(spacing: 16) {
            MoodFace(expression: .sad, color: .faceSedih, size: 90)
            MoodFace(expression: .scared, color: .faceTakut, size: 90)
            MoodFace(expression: .mad, color: .faceMarah, size: 90)
        }
    }
    .padding()
    .background(Color.backgroundColor)
}
