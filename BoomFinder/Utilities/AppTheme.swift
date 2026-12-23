//
//  AppTheme.swift
//  BoomFinder
//
//  Created by Manuel Gonzalez Lara on 14/12/26.
//

import SwiftUI

struct AppTheme {
    let primary: Color
    let secondary: Color
    let background: Color

    static let standard = AppTheme(
        primary: Color("BasicPrimary"),
        secondary: Color("BasicSecondary"),
        background: Color(.systemBackground)
    )
}

@Observable
final class ThemeManager {
    var current: AppTheme = .standard
}
