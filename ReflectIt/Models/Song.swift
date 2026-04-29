//
//  Song.swift
//  ReflectIt
//
//  Created by Walker Valentinus Simanjuntak on 29/04/26.
//

import Foundation

struct Song {
    let id = UUID()
    let songTitle: String
    let songNumber: String
    
    static let sampleSong = Song(
        songTitle: "Kami Puji dengan Riang",
        songNumber: "KJ. Nomor 3"
    )
}
