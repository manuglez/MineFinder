//
//  ContentView.swift
//  BoomFinder
//
//  Created by Manuel Gonzalez Lara on 07/09/26.
//

import SwiftUI

struct ContentView: View {
    @Environment(ThemeManager.self) private var themeManager

  @State private var boomsLeft = 0
  @State private var count = 0

  @State var gameManager = BoardManager()
  @State private var timerModel = TimerModel()

  private var score: Double {
    guard timerModel.seconds > 0 else { return 0.0 }
    let value = Double(gameManager.clickCount) / Double(timerModel.seconds) * 100
    return Double(round(100 * value) / 100)
  }

  func reset() {
    boomsLeft = 0
    count += 1
    gameManager.reset()
    timerModel.reset()
  }

  var body: some View {
    NavigationStack {
      VStack(alignment: .center, spacing: 10) {
        HStack() {
            Label {
                Text("Booms: \(boomsLeft) (\(gameManager.gameLevel.rawValue.capitalized))")
            } icon: {
                Image(systemName: "burst.fill")
                    .foregroundStyle(themeManager.current.secondary)
            }

          Spacer()

          TimerView(timerModel: timerModel)
        }
        .tint(themeManager.current.secondary)
        .frame(maxWidth: .infinity)
        .padding(.horizontal, 20)
        .padding(.bottom, 20)
        .padding(.top, 10)

        HStack(alignment: .top) {
          Spacer()
          BoardGrid(boomsLeft: $boomsLeft)
            .id(count)
          Spacer()
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)

        Button(action: {
          reset()
        }) {
          Text("RESET")
            .font(.system(size: 24, weight: .medium))
            .foregroundStyle(Color(uiColor: .lightText))
        }
        .buttonStyle(.bordered)
        .frame(maxWidth: .infinity)
        .background {
          Capsule(style: .continuous)
            .fill(.link)

        }
      }
      .padding(.horizontal, 10)
      .navigationTitle("BoomFinder")
      .navigationBarTitleDisplayMode(.inline)
      .toolbarBackground(themeManager.current.primary, for: .navigationBar)
      .toolbarBackground(.visible, for: .navigationBar)

      .toolbar {
        ToolbarItem(placement: .topBarLeading) {
          NavigationLink {
            VStack {
              LeaderboardView()
              Spacer()
            }
          } label: {
            Image(systemName: "trophy.fill")
          }
        }
        ToolbarItem(placement: .topBarTrailing) {
          NavigationLink {
            SettingsView()
              .environment(gameManager)
          } label: {
            Image(systemName: "slider.horizontal.3")
          }
        }

      }
      .sheet(isPresented: $gameManager.showWinSheet) {
        WinSheetView(
            seconds: timerModel.seconds,
            gameLevel: gameManager.gameLevel,
            score: self.score
        )
        .padding()
        .presentationDetents([.large, .large])
        .presentationBackground(.regularMaterial)
        .presentationCornerRadius(24)
      }
      .sheet(isPresented: $gameManager.showLoseSheet) {
        LoseSheetView(
          seconds: timerModel.seconds,
          gameLevel: String(describing: gameManager.gameLevel)
        )
        .padding()
        .presentationDetents([.medium])
        .presentationBackground(.regularMaterial)
        .presentationCornerRadius(24)
      }

      .environment(gameManager)
      .environment(timerModel)

    }
    .onDisappear {
      timerModel.stop()
    }
  }
}

#Preview {
    ContentView()
        .environment(ThemeManager())
}

