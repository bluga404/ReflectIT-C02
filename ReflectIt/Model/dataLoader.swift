//
//  dataLoader.swift
//  ReflectIt
//
//  Created by Walker Valentinus Simanjuntak on 25/04/26.
//

import Foundation

class DataLoader {
    static func loadVerses() -> [Verse] {
        // Mencari lokasi file data.json di dalam app bundle
        guard let url = Bundle.main.url(forResource: "data", withExtension: "json") else {
            print("File data.json tidak ditemukan di Bundle")
            return []
        }
        
        do {
            let data = try Data(contentsOf: url)
            let decoder = JSONDecoder()
            // Mengubah data mentah menjadi array of Verse
            let decodedData = try decoder.decode([Verse].self, from: data)
            return decodedData
        } catch {
            print("Gagal mendecode JSON: \(error)")
            return []
        }
    }
}
