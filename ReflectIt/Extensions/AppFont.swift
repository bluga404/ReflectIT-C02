//
//  AppFont.swift
//  ReflectIT
//
//  Text styles for the whole app. Use `.appText(.style)` instead of
//  setting fonts by hand, so every screen keeps the same hierarchy.
//
//  Fonts are Apple's system fonts, so nothing is bundled:
//  - New York (`design: .serif`) for what you read and write:
//    titles, Bible verses, songs and journal text.
//  - SF Pro (default design) for what you operate: labels, notes, buttons.
//  Every style is tied to a Dynamic Type text style, so it grows with
//  the user's text size setting.
//

import SwiftUI

enum AppTextStyle {
    /// Big title at the top of a screen.
    case screenTitle
    /// Heading of a card, for example "Ucapan Syukur".
    case cardTitle
    /// Smaller heading in lists, for example the date of an entry.
    case listTitle
    /// Bible verse, song title, and other quoted text.
    case scripture
    /// Text the user writes, and guide text above it.
    case journal
    /// Shorter journal text, for example a preview in a list.
    case journalSmall
    /// Short label, for example a verse reference.
    case label
    /// Section label above a text box.
    case sectionLabel
    /// Small note, for example a citation.
    case note
    /// Text on buttons.
    case button
    /// Name of an emotion.
    case emotionName

    var font: Font {
        switch self {
        case .screenTitle: return .system(.largeTitle, design: .serif, weight: .medium)
        case .cardTitle: return .system(.title2, design: .serif, weight: .medium)
        case .listTitle: return .system(.title3, design: .serif, weight: .medium)
        case .scripture, .journal: return .system(.body, design: .serif)
        case .journalSmall: return .system(.subheadline, design: .serif)
        case .label: return .system(.subheadline, weight: .semibold)
        case .sectionLabel: return .system(.footnote, weight: .semibold)
        case .note: return .system(.footnote)
        case .button: return .system(.headline, weight: .semibold)
        case .emotionName: return .system(.title3)
        }
    }

    /// Extra space between lines, in points at the default text size.
    /// Indonesian has long words, so reading text gets more room.
    var lineSpacing: CGFloat {
        switch self {
        case .scripture, .journal: return 6
        case .journalSmall: return 4
        case .screenTitle: return 2
        default: return 0
        }
    }
}

private struct AppTextModifier: ViewModifier {
    let style: AppTextStyle
    /// Makes the line spacing grow with the text size, like the font does.
    @ScaledMetric(relativeTo: .body) private var scale: CGFloat = 1

    func body(content: Content) -> some View {
        content
            .font(style.font)
            .lineSpacing(style.lineSpacing * scale)
    }
}

extension View {
    func appText(_ style: AppTextStyle) -> some View {
        modifier(AppTextModifier(style: style))
    }
}

#Preview("Hierarchy") {
    ScrollView {
        VStack(alignment: .leading, spacing: 16) {
            Text("Firman untukmu hari ini").appText(.screenTitle)
            Text("Ucapan Syukur").appText(.cardTitle)
            Text("5 Desember 2026").appText(.listTitle)
            Text("Sebab jika kita hidup, kita hidup untuk Tuhan, dan jika kita mati, kita mati untuk Tuhan.")
                .appText(.scripture)
            Text("Hari ini aku belajar sabar menghadapi banyak hal.").appText(.journal)
            Text("Pratinjau refleksi di daftar.").appText(.journalSmall)
            Text("Roma 14:8").appText(.label)
            Text("Ucapan syukur").appText(.sectionLabel)
            Text("Dikutip dari ALKITAB (TB) © LAI 1974").appText(.note)
            Text("Selanjutnya").appText(.button)
            Text("Senang").appText(.emotionName)
        }
        .padding()
    }
    .background(Color.backgroundColor)
}
