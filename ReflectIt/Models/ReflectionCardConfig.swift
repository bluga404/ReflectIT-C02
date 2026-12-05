//
//  ReflectionCardConfig.swift
//  ReflectIT
//
//  Created by Walker Valentinus Simanjuntak on 01/05/26.
//

import SwiftUI

struct ReflectionCardConfig {
    /// Position in the whole flow (see `Layout.totalSteps`).
    let step: Int
    let screenTitle: String
    /// Pale color at the top of the screen.
    let tint: Color
    let title: String
    let description: String
    let placeholder: String
    let keyPath: ReferenceWritableKeyPath<JournalClass, String>
    /// Show a small verse line under the prompt (Refleksi only).
    var showsVerse: Bool = false
}

extension ReflectionCardConfig {
    
    static let gratitude = ReflectionCardConfig(
        step: 4,
        screenTitle: "Berikan syukur kepada Tuhan",
        tint: .tintSyukur,
        title: "Ucapan Syukur",
        description: "Hal baik apa yang terjadi hari ini dan apa yang ingin kamu syukuri dari hal tersebut?",
        placeholder: "Aku ingin berterima kasih kepada-Mu karena hari ini Engkau telah...",
        keyPath: \.gratitudeText
    )
    
    static let reflection = ReflectionCardConfig(
        step: 5,
        screenTitle: "Tinjau harimu bersama Tuhan",
        tint: .tintRefleksi,
        title: "Refleksi Diri",
        description: "Kejadian apa yang kamu alami hari ini? dan apa menurutmu makna ayat yang kamu baca pada kejadian tersebut?",
        placeholder: "Hari ini aku mengalami... dan ayat tadi mengingatkanku bahwa...",
        keyPath: \.reflectionText,
        showsVerse: true
    )
    
    static let confession = ReflectionCardConfig(
        step: 6,
        screenTitle: "Sadari setiap kekurangan diri",
        tint: .tintPengakuan,
        title: "Pengakuan Diri",
        description: "Apa kekurangan atau kesalahan dari hari ini yang ingin kamu perbaiki?",
        placeholder: "Aku menyadari bahwa...",
        keyPath: \.selfCorrectionText
    )
    
    static let hope = ReflectionCardConfig(
        step: 7,
        screenTitle: "Undang Tuhan untuk membimbingmu",
        tint: .tintHarapan,
        title: "Harapan",
        description: "Apa harapan atau kekhawatiranmu yang ingin kamu serahkan pada‑Nya?",
        placeholder: "Aku berharap...",
        keyPath: \.hopeText
    )
}
