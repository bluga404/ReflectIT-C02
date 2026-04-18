//
//  File.swift
//  ReflectIt
//
//  Created by Walker Valentinus Simanjuntak on 18/04/26.
//

import Foundation

struct JournalItem: Identifiable {
    let id = UUID()
    let date = Date()
    let thankfulText: String
    let reasonText: String
    let reminderText: String
    let actionText: String
}
