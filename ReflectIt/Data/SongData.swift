//
//  SongData.swift
//  ReflectIt
//
//  Created by Walker Valentinus Simanjuntak on 22/04/26.
//

struct SongData {
    static let songCollection: [Song] = [
        
        // MARK: - SENANG (Happy)
        Song(songTitle: "Haleluya, Pujilah",
             songNumber: "KJ. Nomor 1",
             category: .senang),
        Song(songTitle: "Kami Puji dengan Riang",
             songNumber: "KJ. Nomor 3",
             category: .senang),
        
        // MARK: - TERKEJUT (Surprised)
        Song(songTitle: "Hai Mari Sembah",
             songNumber: "KJ. Nomor 4",
             category: .terkejut),
        Song(songTitle: "Muliakan Tuhan Allah",
             songNumber: "KJ. Nomor 14",
             category: .terkejut),
        
        // MARK: - MARAH (Angry)
        Song(songTitle: "Tuhan Allah, NamaMu",
             songNumber: "KJ. Nomor 5",
             category: .marah),
        Song(songTitle: "Ya Tuhan, Kami Puji NamaMu Besar",
             songNumber: "KJ. Nomor 7",
             category: .marah),
        
        // MARK: - MUAK (Disgusted)
        Song(songTitle: "BagiMu Tuhan, Nyanyianku",
             songNumber: "KJ. Nomor 8",
             category: .muak),
        Song(songTitle: "Puji, Hai Jiwaku, Puji Tuhan",
             songNumber: "KJ. Nomor 9",
             category: .muak),
        
        // MARK: - SEDIH (Sad)
        Song(songTitle: "Suci, Suci, Suci",
             songNumber: "KJ. Nomor 2",
             category: .sedih),
        Song(songTitle: "Allah Bapa, Tuhan",
             songNumber: "KJ. Nomor 13",
             category: .sedih),
        
        // MARK: - TAKUT (Fearful)
        Song(songTitle: "Pujilah Tuhan, Sang Raja",
             songNumber: "KJ. Nomor 10",
             category: .takut),
        Song(songTitle: "Anak-Anak, Mari Nyanyi",
             songNumber: "KJ. Nomor 11",
             category: .takut),
        
        // MARK: - JIJIK (Loathing)
        Song(songTitle: "Hai Masyhurkanlah",
             songNumber: "KJ. Nomor 6",
             category: .jijik),
        Song(songTitle: "Anak-Anak, Pujilah",
             songNumber: "KJ. Nomor 12",
             category: .jijik)
    ]
}
