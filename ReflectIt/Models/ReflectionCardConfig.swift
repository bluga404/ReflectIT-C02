//
//  ReflectionCardConfig.swift
//  ReflectIt
//
//  Created by Walker Valentinus Simanjuntak on 01/05/26.
//

struct ReflectionCardConfig {
    let screenTitle: String
    let title: String
    let description: String
    let placeholder: String
    let keyPath: ReferenceWritableKeyPath<JournalClass, String>
}

extension ReflectionCardConfig {
    
    static let gratitude = ReflectionCardConfig(
        screenTitle: "Berikan syukur\nkepada Tuhan",
        title: "Ucapan Syukur",
        description: "Hal baik apa yang terjadi hari ini dan apa yang ingin kamu syukuri dari hal tersebut?",
        placeholder: "Aku ingin berterima kasih kepada-Mu karena hari ini Engkau telah...",
        keyPath: \.gratitudeText
    )
    
    static let reflection = ReflectionCardConfig(
        screenTitle: "Tinjau harimu\nbersama Tuhan",
        title: "Refleksi Diri",
        description: "Kejadian apa yang kamu alami hari ini? dan apa menurutmu makna ayat yang kamu baca pada kejadian tersebut?",
        placeholder: "Hari ini aku mengalami... dan ayat tadi mengingatkanku bahwa...",
        keyPath: \.reflectionText
    )
    
    static let confession = ReflectionCardConfig(
        screenTitle: "Sadari setiap\nkekurangan diri",
        title: "Pengakuan Diri",
        description: "Apa kekurangan atau kesalahan dari hari ini yang ingin kamu perbaiki?",
        placeholder: "Aku menyadari bahwa...",
        keyPath: \.selfCorrectionText
    )
    
    static let hope = ReflectionCardConfig(
        screenTitle: "Undang Tuhan untuk\nmembimbingmu",
        title: "Harapan",
        description: "Apa harapan atau kekhawatiranmu yang ingin kamu serahkan pada-Nya?",
        placeholder: "Aku berharap...",
        keyPath: \.hopeText
    )
}
