//
//  LeaderboardView.swift
//  BoomFinder
//
//  Created by Manuel Gonzalez Lara on 05/10/26.
//

import SwiftUI
import SwiftData

struct LeaderboardView: View {
    @Environment(ThemeManager.self) private var themeManager

  @State private var currentLevel: BoomLevel = .beginner

    private func setupUI() {
        // Selected segment background color
        UISegmentedControl.appearance().selectedSegmentTintColor = UIColor(Color.accentColor)

        // Unselected track background color
        UISegmentedControl.appearance().backgroundColor = UIColor(themeManager.current.secondary)

        // Selected text color
        UISegmentedControl.appearance().setTitleTextAttributes(
            [.foregroundColor: UIColor.white],
            for: .selected
        )

        // Unselected text color
        UISegmentedControl.appearance().setTitleTextAttributes(
            [.foregroundColor: UIColor.label],
            for: .normal
        )
    }

    var body: some View {
      VStack {
        HStack {
          Text("Leaderboard")
            .font(.title)
            .fontWeight(.semibold)
        }
        .padding()
        Picker("Level", selection: $currentLevel) {
          ForEach (BoomLevel.allCases) { levelItem in
            Text(levelItem.rawValue.capitalized)
          }
        }
        .pickerStyle(.segmented)

          LeaderTableView(level: currentLevel)
      }
      .padding(.horizontal, 10)
      .onAppear {
          setupUI()
      }
      .toolbarBackground(themeManager.current.primary, for: .navigationBar)
      .toolbarBackground(.visible, for: .navigationBar)
    }
}


#Preview {
    NavigationStack {
        LeaderboardView()
            .environment(ThemeManager())
            .modelContainer(ScoreRecord.previewEmpty)
    }
}
