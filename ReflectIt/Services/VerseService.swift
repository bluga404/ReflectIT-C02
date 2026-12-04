//
//  VerseService.swift
//  ReflectIt
//

import Foundation

final class VerseService {
    private struct CatalogFile: Decodable {
        let sourceURL: String
        let verses: [CatalogEntry]
    }

    private struct CatalogEntry: Decodable {
        let verseChapter: String
        let verseContent: String
        let citation: String
    }

    private static let citation = "Dikutip dari ALKITAB (TB) © LAI 1974"
    private static let catalogs: [(emotion: EmotionType, name: String)] = [
        (.senang, "VersesSenang"),
        (.sedih, "VersesSedih"),
        (.takut, "VersesTakut"),
        (.marah, "VersesMarah")
    ]

    private static let versesByEmotion: [EmotionType: [Verse]] = {
        Dictionary(uniqueKeysWithValues: catalogs.map { catalog in
            (catalog.emotion, loadCatalog(named: catalog.name, emotion: catalog.emotion))
        })
    }()

    private static func loadCatalog(named name: String, emotion: EmotionType) -> [Verse] {
        guard let url = Bundle.main.url(forResource: name, withExtension: "json"),
              let data = try? Data(contentsOf: url),
              let catalog = try? JSONDecoder().decode(CatalogFile.self, from: data),
              !catalog.sourceURL.isEmpty else {
            return []
        }

        return catalog.verses.compactMap { entry in
            guard !entry.verseChapter.isEmpty,
                  !entry.verseContent.isEmpty,
                  entry.citation == citation else {
                return nil
            }

            return Verse(
                verseChapter: entry.verseChapter,
                verseContent: entry.verseContent,
                citation: entry.citation,
                emotion: emotion
            )
        }
    }

    func getRandomVerse(for emotion: Emotion) -> Verse? {
        Self.versesByEmotion[emotion.type]?.randomElement()
    }
}
