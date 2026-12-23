//
//  GlobalSettings.swift
//  BoomFinder
//
//  Created by Manuel Gonzalez Lara on 03/12/26.
//

import SwiftUI

struct GlobalSettings {
    @AppStorage("gameLevel") var gameLevel: BoomLevel = .beginner
    @AppStorage("gameCols") var gameCols: Int = 10
    @AppStorage("gameRows") var gameRows: Int = 10
}
