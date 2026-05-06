//
//  ReflectionCardConfig.swift
//  ReflectIt
//
//  Created by Walker Valentinus Simanjuntak on 01/05/26.
//

struct ReflectionCardConfig {
    let title: String
    let description: String
    let placeholder: String
    let keyPath: ReferenceWritableKeyPath<JournalClass, String>
}

extension ReflectionCardConfig {
    
    static let gratitude = ReflectionCardConfig(
        title: "Ucapan Syukur",
        description: "Hal baik apa yang terjadi hari ini dan apa yang ingin kamu syukuri dari hal tersebut?",
        placeholder: "Aku ingin berterima kasih kepada-Mu karena hari ini Engkau telah...",
        keyPath: \.gratitudeText
    )
    
    static let reflection = ReflectionCardConfig(
        title: "Refleksi Diri",
        description: "Kejadian apa yang kamu alami hari ini? dan apa menurutmu makna ayat yang kamu baca pada kejadian tersebut?",
        placeholder: "Aku ingin berterima kasih kepada-Mu karena hari ini Engkau telah...",
        keyPath: \.reflectionText
    )
    
    static let confession = ReflectionCardConfig(
        title: "Pengakuan Diri",
        description: "Apa kekurangan atau kesalahan dari hari ini yang ingin kamu perbaiki?",
        placeholder: "Aku menyadari bahwa...",
        keyPath: \.selfCorrectionText
    )
    
    static let hope = ReflectionCardConfig(
        title: "Harapan",
        description: "Apa harapan atau kekhawatiranmu yang ingin kamu serahkan pada-Nya?",
        placeholder: "Aku berharap...",
        keyPath: \.hopeText
    )
}
