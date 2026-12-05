//
//  SongService.swift
//  ReflectIt
//
//  Created by Walker Valentinus Simanjuntak on 29/04/26.
//

import Foundation

final class SongService {

    // MARK: - Songs per emotion (placeholder)
    // TODO: Add songs that fit each emotion, for example:
    // .sedih: [Song(songTitle: "...", songNumber: "KJ. Nomor ...")]
    // While a list is empty, a random song from `generalSongs` is used.
    private let songsByEmotion: [EmotionType: [Song]] = [
        .senang: [],
        .sedih: [],
        .takut: [],
        .marah: []
    ]

    // MARK: - General songs (fallback)
    private let generalSongs: [Song] = [
        Song(songTitle: "Haleluya, Pujilah",songNumber: "KJ. Nomor 1"),
        Song(songTitle: "Kami Puji dengan Riang",songNumber: "KJ. Nomor 3"),
        Song(songTitle: "Hai Mari Sembah",songNumber: "KJ. Nomor 4"),
        Song(songTitle: "Muliakan Tuhan Allah",songNumber: "KJ. Nomor 14"),
        Song(songTitle: "Tuhan Allah, NamaMu",songNumber: "KJ. Nomor 5"),
        Song(songTitle: "Ya Tuhan, Kami Puji NamaMu Besar",songNumber: "KJ. Nomor 7"),
        Song(songTitle: "BagiMu Tuhan, Nyanyianku",songNumber: "KJ. Nomor 8"),
        Song(songTitle: "Puji, Hai Jiwaku, Puji Tuhan",songNumber: "KJ. Nomor 9"),
        Song(songTitle: "Suci, Suci, Suci",songNumber: "KJ. Nomor 2"),
        Song(songTitle: "Allah Bapa, Tuhan",songNumber: "KJ. Nomor 13"),
        Song(songTitle: "Pujilah Tuhan, Sang Raja",songNumber: "KJ. Nomor 10"),
        Song(songTitle: "Anak-Anak, Mari Nyanyi",songNumber: "KJ. Nomor 11"),
        Song(songTitle: "Hai Masyhurkanlah",songNumber: "KJ. Nomor 6"),
        Song(songTitle: "Anak-Anak, Pujilah",songNumber: "KJ. Nomor 12"),
        Song(songTitle: "Berhimpun Semua",songNumber: "KJ. Nomor 15"),
        Song(songTitle: "Ya Khalik Semesta",songNumber: "KJ. Nomor 16"),
        Song(songTitle: "Tuhan Allah Hadir",songNumber: "KJ. Nomor 17"),
        Song(songTitle: "Allah Hadir Bagi Kita",songNumber: "KJ. Nomor 18"),
        Song(songTitle: "Tuhanku Yesus",songNumber: "KJ. Nomor 19"),
        Song(songTitle: "O Hari Istirahat",songNumber: "KJ. Nomor 20"),
        Song(songTitle: "Hari Minggu, Hari Yang Mulia",songNumber: "KJ. Nomor 21"),
        Song(songTitle: "Mari Bersukaria Datang kepada-Nya",songNumber: "KJ. Nomor 22"),
        Song(songTitle: "Ya Allah Bapa",songNumber: "KJ. Nomor 23"),
        Song(songTitle: "Dari Lembah Sengsaraku", songNumber: "KJ. Nomor 24A"),
        Song(songTitle: "Dari Lembah Sengsaraku", songNumber: "KJ. Nomor 24B"),
        Song(songTitle: "Ya Allahku, di Cah'yaMu", songNumber: "KJ. Nomor 25"),
        Song(songTitle: "Mampirlah, Dengar Doaku", songNumber: "KJ. Nomor 26"),
        Song(songTitle: "Meski Tak Layak Diriku", songNumber: "KJ. Nomor 27"),
        Song(songTitle: "Ya Yesus, Tolonglah", songNumber: "KJ. Nomor 28"),
        Song(songTitle: "Di Muka Tuhan Yesus", songNumber: "KJ. Nomor 29"),
        Song(songTitle: "Angin Ribut Menyerang", songNumber: "KJ. Nomor 30A"),
        Song(songTitle: "Angin Ribut Menyerang", songNumber: "KJ. Nomor 30B"),
        Song(songTitle: "Mungkinkah Aku pun Serta", songNumber: "KJ. Nomor 31A"),
        Song(songTitle: "Mungkinkah Aku pun Serta", songNumber: "KJ. Nomor 31B"),
        Song(songTitle: "Kulihat SalibMu", songNumber: "KJ. Nomor 32"),
        Song(songTitle: "SuaraMu Kudengar", songNumber: "KJ. Nomor 33"),
        Song(songTitle: "Di Salib Yesus di Kalvari", songNumber: "KJ. Nomor 34"),
        Song(songTitle: "Tercurah Darah Tuhanku", songNumber: "KJ. Nomor 35"),
        Song(songTitle: "Dihapuskan Dosaku", songNumber: "KJ. Nomor 36"),
        Song(songTitle: "Batu Karang Yang Teguh", songNumber: "KJ. Nomor 37A"),
        Song(songTitle: "Batu Karang Yang Teguh", songNumber: "KJ. Nomor 37B"),
        Song(songTitle: "T'lah Kutemukan Dasar Kuat", songNumber: "KJ. Nomor 38"),
        Song(songTitle: "'Ku Diberi Belas Kasihan", songNumber: "KJ. Nomor 39"),
        Song(songTitle: "Ajaib Benar Anugerah", songNumber: "KJ. Nomor 40"),
        Song(songTitle: "Terbukalah Sorga", songNumber: "KJ. Nomor 41"),
        Song(songTitle: "Tuhan, Kasihani", songNumber: "KJ. Nomor 42"),
        Song(songTitle: "Tuhan, Kasihani Kami", songNumber: "KJ. Nomor 43"),
        Song(songTitle: "Tuhan, Kasihanilah", songNumber: "KJ. Nomor 44"),
        Song(songTitle: "Muliakan Allah yang Esa", songNumber: "KJ. Nomor 45"),
        Song(songTitle: "Besarkan Nama Tuhan", songNumber: "KJ. Nomor 46"),
        Song(songTitle: "Pujilah", songNumber: "KJ. Nomor 47"),
        Song(songTitle: "Kemuliaan Bagi Bapa", songNumber: "KJ. Nomor 48"),
        Song(songTitle: "Firman Allah Jayalah", songNumber: "KJ. Nomor 49"),
        Song(songTitle: "SabdaMu Abadi", songNumber: "KJ. Nomor 50A"),
        Song(songTitle: "SabdaMu Abadi", songNumber: "KJ. Nomor 50B"),
        Song(songTitle: "Kitab Suci, Hartaku", songNumber: "KJ. Nomor 51"),
        Song(songTitle: "Sabda Tuhan Allah", songNumber: "KJ. Nomor 52"),
        Song(songTitle: "Tuhan Allah T'lah Berfirman", songNumber: "KJ. Nomor 53"),
        Song(songTitle: "Tak Kita Menyerahkan", songNumber: "KJ. Nomor 54"),
        Song(songTitle: "Ya Sumber Kasih, Roh Kudus", songNumber: "KJ. Nomor 55"),
        Song(songTitle: "Datanglah Kepadaku, ya Roh Kudus", songNumber: "KJ. Nomor 56"),
        Song(songTitle: "Yesus, Lihat UmatMu", songNumber: "KJ. Nomor 57"),
        Song(songTitle: "Mahakasih Yang Ilahi", songNumber: "KJ. Nomor 58"),
        Song(songTitle: "Bersabdalah, Tuhan", songNumber: "KJ. Nomor 59"),
        Song(songTitle: "Hai Makhluk Alam Semesta", songNumber: "KJ. Nomor 60"),
        Song(songTitle: "Sungguh Indah Alam", songNumber: "KJ. Nomor 61"),
        Song(songTitle: "Allahkulah Kuatku dan Mazmurku", songNumber: "KJ. Nomor 62"),
        Song(songTitle: "Tuhan, karyaMu Sungguh Besar", songNumber: "KJ. Nomor 63"),
        Song(songTitle: "Bila Kulihat Bintang Gemerlapan", songNumber: "KJ. Nomor 64"),
        Song(songTitle: "Cakrawala dan Malaikat", songNumber: "KJ. Nomor 65"),
        Song(songTitle: "Di Gunung dan Di Lurah", songNumber: "KJ. Nomor 66"),
        Song(songTitle: "Hai Anak-Anak, Muda dan Belia", songNumber: "KJ. Nomor 67"),
        Song(songTitle: "Tahukah Kamu Jumlah Bintang", songNumber: "KJ. Nomor 68"),
        Song(songTitle: "Pada Mulanya", songNumber: "KJ. Nomor 69"),
        Song(songTitle: "Hujan, Hujan", songNumber: "KJ. Nomor 70"),
        Song(songTitle: "Abraham, Abraham", songNumber: "KJ. Nomor 71"),
        Song(songTitle: "Agungkan Allahmu", songNumber: "KJ. Nomor 72"),
        Song(songTitle: "Hai Langit, Pasanglah Telingamu", songNumber: "KJ. Nomor 73"),
        Song(songTitle: "Seisi Padang Belantara", songNumber: "KJ. Nomor 74"),
        Song(songTitle: "Raja Daud yang Agung", songNumber: "KJ. Nomor 75"),
        Song(songTitle: "Kau yang Lama Dinantikan", songNumber: "KJ. Nomor 76"),
        Song(songTitle: "Hatiku Bersukaria", songNumber: "KJ. Nomor 77"),
        Song(songTitle: "Waktu Herodes Raja di Yudea", songNumber: "KJ. Nomor 78"),
        Song(songTitle: "Mahaterpuji Allahku", songNumber: "KJ. Nomor 79"),
        Song(songTitle: "Kiranya Langit Terbelah", songNumber: "KJ. Nomor 80"),
        Song(songTitle: "O, Datanglah, Imanuel", songNumber: "KJ. Nomor 81"),
        Song(songTitle: "Jurus'lamat, Datanglah", songNumber: "KJ. Nomor 82"),
        Song(songTitle: "Terbitlah Bintang Timur", songNumber: "KJ. Nomor 83"),
        Song(songTitle: "Ya Yesus, Dikau Kurindukan", songNumber: "KJ. Nomor 84"),
        Song(songTitle: "Kusongsong Bagaimana", songNumber: "KJ. Nomor 85"),
        Song(songTitle: "Pencipta Bintang Semesta", songNumber: "KJ. Nomor 86"),
        Song(songTitle: "Gapuramu Lapangkanlah", songNumber: "KJ. Nomor 87"),
        Song(songTitle: "Hai Waris Kerajaan", songNumber: "KJ. Nomor 88"),
        Song(songTitle: "Berlayar Baht'ra Rahmat", songNumber: "KJ. Nomor 89"),
        Song(songTitle: "Bernyanyilah, Puteri Sion", songNumber: "KJ. Nomor 90"),
        Song(songTitle: "Putri Sion, Nyanyilah", songNumber: "KJ. Nomor 91"),
        Song(songTitle: "Malam Kudus", songNumber: "KJ. Nomor 92"),
        Song(songTitle: "Tumbuhlah Tunas Baru", songNumber: "KJ. Nomor 93"),
        Song(songTitle: "Hai Kota Mungil Betlehem", songNumber: "KJ. Nomor 94"),
        Song(songTitle: "Gembala Waktu Malam G'lap", songNumber: "KJ. Nomor 95A"),
        Song(songTitle: "Gembala Waktu Malam G'lap", songNumber: "KJ. Nomor 95B"),
        Song(songTitle: "Di Malam Sunyi Bergema", songNumber: "KJ. Nomor 96"),
        Song(songTitle: "Hai Malaikat dari Sorga", songNumber: "KJ. Nomor 97"),
        Song(songTitle: "Jauh dari Sorga Datangku", songNumber: "KJ. Nomor 98"),
        Song(songTitle: "Gita Sorga Bergema", songNumber: "KJ. Nomor 99"),
        Song(songTitle: "Muliakanlah", songNumber: "KJ. Nomor 100")
    ]
    
    /// Picks a random song for the emotion.
    /// Falls back to the general list while the emotion has no songs yet.
    func getRandomSong(for emotion: EmotionType) -> Song? {
        if let song = songsByEmotion[emotion]?.randomElement() {
            return song
        }
        return generalSongs.randomElement()
    }
}
