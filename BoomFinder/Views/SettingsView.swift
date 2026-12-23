//
//  SettingsView.swift
//  BoomFinder
//
//  Created by Manuel Gonzalez Lara on 22/09/26.
//

import SwiftUI

struct SettingsView: View {
  @Environment(BoardManager.self) var gameManager
  
  @State private var columns = 10
  @State private var rows = 10
  @State private var maxBooms = 10
  @State private var boomsLevel: BoomLevel = .beginner

  var maxLimitBoom: Int { (columns * rows) - 1 }

  private func updateBoomsLevel() {
      gameManager.gameLevel = boomsLevel
      maxBooms = gameManager.gameMaxBooms
  }

  var body: some View {
    ScrollView(.vertical) {
      VStack {
        SettingsStepperView(
          label: "Columns",
          value: $columns,
          onChange: {
            gameManager.gameColumns = columns
            updateBoomsLevel()
          }
        )
        Divider()
        SettingsStepperView(
          label: "Rows",
          value: $rows,
          onChange: {
            gameManager.gameRows = rows
            updateBoomsLevel()
          }
        )
        Divider()

        HStack {
          Text("Level (\(maxBooms) booms)")
          Spacer()
          Picker("Bombs", selection: $boomsLevel) {
            ForEach(BoomLevel.allCases) { level in
              Text(level.rawValue.capitalized)
            }
          }
          .pickerStyle(.menu)
          .onChange(of: boomsLevel) {
            updateBoomsLevel()
          }
        }
        .padding(.horizontal, 10)
        Divider()
      }
      .padding()
    }
    .navigationTitle("Settings")
    .onAppear {
      columns = gameManager.gameColumns
      rows = gameManager.gameRows
      boomsLevel = gameManager.gameLevel
      updateBoomsLevel()
    }
}
  }


#Preview {
    SettingsView()
    .environment(BoardManager())
}
