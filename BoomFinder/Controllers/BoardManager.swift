//
//  BoardManager.swift
//  BoomFinder
//
//  Created by Manuel Gonzalez Lara on 09/09/26.
//

import SwiftUI
import Observation

@Observable
class BoardManager {
    init() {
        print("BoardManager init")
    }

    var gameLost: Bool = false {
        didSet {
            handleGameEnded()
        }
    }
    var gameWin: Bool = false {
        didSet {
            handleGameEnded()
        }
    }

  var showLoseSheet: Bool = false
  var showWinSheet: Bool = false
  var gameColumns: Int = 10
  var showGameSg: Int = 10
  var gameRows: Int = 10

    var gameMaxBooms: Int {
        Int(Float (gameColumns * gameRows) * Constants.boomDensity(level: gameLevel))
    }

  var clickCount: Int = 0
    var gameLevel: BoomLevel {
        set {
            GlobalSettings().gameLevel = newValue
        }

        get {
            GlobalSettings().gameLevel
        }
    }

    var gameStarted: Bool { !gameLost && !gameWin }

    private func handleGameEnded() {
        if gameLost {
            showLoseSheet = true
        }

        if gameWin {
            showWinSheet = true
        }
    }
    
  func reset() {
    gameLost = false
    gameWin = false
  }

}
