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
        guard let url = Bundle.main.url(forResource: name, withExtension: "json") else {
            assertionFailure("Missing verse file: \(name).json")
            return []
        }

        let catalog: CatalogFile
        do {
            let data = try Data(contentsOf: url)
            catalog = try JSONDecoder().decode(CatalogFile.self, from: data)
        } catch {
            // Stops a debug build so a broken JSON file is noticed early.
            assertionFailure("Could not read \(name).json: \(error)")
            return []
        }

        guard !catalog.sourceURL.isEmpty else {
            assertionFailure("\(name).json has no sourceURL")
            return []
        }

        let verses: [Verse] = catalog.verses.compactMap { entry in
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

        if verses.count < catalog.verses.count {
            assertionFailure("\(name).json: \(catalog.verses.count - verses.count) verses skipped (empty text or wrong citation)")
        }
        return verses
    }

    func getRandomVerse(for emotion: Emotion) -> Verse? {
        Self.versesByEmotion[emotion.type]?.randomElement()
    }
}
