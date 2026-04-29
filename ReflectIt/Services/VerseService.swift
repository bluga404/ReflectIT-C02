//
//  VerseService.swift
//  ReflectIt
//
//  Created by Walker Valentinus Simanjuntak on 29/04/26.
//

import Foundation

class VerseService {
    private let verses: [Verse] = [
        // 1. SENANG
        Verse(
            verseChapter: "Efesus 5:20",
            verseContent: "Ucaplah syukur senantiasa atas segala sesuatu dalam nama Tuhan kita Yesus Kristus kepada Allah dan Bapa kita.",
            emotion: .senang
        ),
        
        // 2. TERKEJUT
        Verse(
            verseChapter: "Matius 6:34",
            verseContent: "Sebab itu janganlah kamu kuatir akan hari besok, karena hari besok mempunyai kesusahannya sendiri.",
            emotion: .terkejut
        ),
        
        // 3. SEDIH
        Verse(
            verseChapter: "Ulangan 31:6",
            verseContent: "Kuatkan dan teguhkanlah hatimu, janganlah takut dan jangan gemetar karena mereka, sebab Tuhan, Allahmu, Dialah yang berjalan menyertai engkau; Ia tidak akan membiarkan engkau dan tidak akan meninggalkan engkau.",
            emotion: .sedih
        ),
        
        // 4. TAKUT
        Verse(
            verseChapter: "Yesaya 35:4",
            verseContent: "Katakanlah kepada orang-orang yang tawar hati: 'Kuatkanlah hati, janganlah takut! Lihatlah, Allahmu akan datang dengan pembalasan dan dengan ganjaran Allah.'",
            emotion: .takut
        ),
        
        // 5. JIJIK
        Verse(
            verseChapter: "Amsal 16:32",
            verseContent: "Orang yang sabar melebihi seorang pahlawan, orang yang menguasai dirinya, melebihi orang yang merebut kota.",
            emotion: .jijik
        ),
        
        // 6. MUAK
        Verse(
            verseChapter: "Amsal 14:29",
            verseContent: "Orang yang sabar besar pengertiannya, tetapi siapa cepat marah membesarkan kebodohan.",
            emotion: .muak
        ),
        
    ]
    
    // function to get the verse
    // Verse? is optional data types, maybe it will returns a Verse, maybe not
    func getVerse(for emotion: Emotion) -> Verse? {
        // if nothing found, returns nil
        // $0 is a shorthand argument, which is an object that being looped (Verse)
        verses.first {
            $0.emotion == emotion.type
        }
        
        // this is the long version, without using shorthand
        // verses.first { verse in
        //    verse.label == emotion.name
        // }
    }
    
    // function to get the verse, but random (in case the data scaled)
    func getRandomVerse(for emotion: Emotion) -> Verse? {
        verses.filter {
            $0.emotion == emotion.type
        }.randomElement()
    }
}
