//
//  BoomFinderApp.swift
//  BoomFinder
//
//  Created by Manuel Gonzalez Lara on 07/09/26.
//

import SwiftUI
import SwiftData

@main
struct BoomFinderApp: App {

    @State private var themeManager = ThemeManager()


    var body: some Scene {
        WindowGroup {
            ContentView()
            .modelContainer(for: ScoreRecord.self)
            .environment(themeManager)
        }
    }
}
