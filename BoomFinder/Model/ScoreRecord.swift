//
//  ScoreRecord.swift
//  BoomFinder
//
//  Created by Manuel Gonzalez Lara on 05/10/26.
//

import Foundation
import SwiftData

@Model
class ScoreRecord {
  var score: Double
  var time: Int
  var alias: String
  var date: Date
  var level: BoomLevel

  init(score: Double, time: Int, alias: String, date: Date, level: BoomLevel) {
    self.score = score
    self.time = time
    self.alias = alias
    self.date = date
    self.level = level
  }
}

extension ScoreRecord {
    @MainActor
    static var preview: ModelContainer {
        let container = try! ModelContainer(for: ScoreRecord.self, configurations: ModelConfiguration(isStoredInMemoryOnly: true))
        container.mainContext.insert(ScoreRecord(score: 100, time: 44, alias: "AAA", date: Date.now, level: .beginner))
        container.mainContext.insert(ScoreRecord(score: 140, time: 50, alias: "BBB", date: Date.now, level: .beginner))
        container.mainContext.insert(ScoreRecord(score: 80, time: 60, alias: "CCC", date: Date.now, level: .beginner))
        container.mainContext.insert(ScoreRecord(score: 73, time: 70, alias: "DDD", date: Date.now, level: .beginner))
        container.mainContext.insert(ScoreRecord(score: 50, time: 100, alias: "EEE", date: Date.now, level: .beginner))

        container.mainContext.insert(ScoreRecord(score: 150, time: 144, alias: "FFF", date: Date.now, level: .medium))
        container.mainContext.insert(ScoreRecord(score: 160, time: 200, alias: "GGG", date: Date.now, level: .medium))
        container.mainContext.insert(ScoreRecord(score: 180, time: 215, alias: "HHH", date: Date.now, level: .medium))

        container.mainContext.insert(ScoreRecord(score: 200, time: 200, alias: "III", date: Date.now, level: .expert))
        container.mainContext.insert(ScoreRecord(score: 230, time: 300, alias: "JJJ", date: Date.now, level: .expert))
        container.mainContext.insert(ScoreRecord(score: 250, time: 400, alias: "KKK", date: Date.now, level: .expert))

        return container
    }

    @MainActor
    static var previewEmpty: ModelContainer {
        let container = try! ModelContainer(for: ScoreRecord.self, configurations: ModelConfiguration(isStoredInMemoryOnly: true))
        return container
    }
}
