//
//  Constants.swift
//  BoomFinder
//
//  Created by Manuel Gonzalez Lara on 24/09/26.
//

import Foundation

struct Constants {
  static let tileSize: CGFloat = 30

    static func boomDensity(level boomsLevel: BoomLevel) -> Float {
        switch boomsLevel {
        case .beginner:
          return 0.123
        case .medium:
          return 0.156
        case .expert:
          return 0.206
        }
      }
}

enum BoomLevel: String, CaseIterable, Identifiable, Codable {
    case beginner, medium, expert
    var id: Self { self }
}
