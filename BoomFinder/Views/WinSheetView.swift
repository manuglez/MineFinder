//
//  WinSheetView.swift
//  BoomFinder
//
//  Created by Manuel Gonzalez Lara on 30/09/26.
//

import SwiftUI
import SwiftData

struct WinSheetView: View {
  @Environment(\.modelContext) private var context
  @State private var showAliasAlert: Bool = false
  @State private var butonDisabled: Bool = false
  @State private var alias = ""

  let seconds: Int
  let gameLevel: BoomLevel
  let score: Double
  let today = Date.now

    var body: some View {
      VStack {
          VStack {
              Text("🎉🎊 All Booms Cleared!! 😎")
                  .font(.title)
                  .fontWeight(.medium)
          }
          .padding(.vertical, 10)
          .frame(maxWidth: .infinity)
          .background(Color(white: 0.8))

          
          HStack {
              Spacer()
              WinItem(label: "TIME (S)", value: String(seconds))
              Spacer()
              WinItem(label: "SCORE", value: String(score))
              Spacer()
              WinItem(label: "DIFFICULTTY", value: gameLevel.rawValue.capitalized)
              Spacer()
          }
          .padding(.top, 10)
          .padding(.bottom, 10)

          .frame(maxWidth: .infinity)

        Button("Save score", role: .confirm, action: {
          showAliasAlert = true
        })
        .buttonStyle(.glassProminent)
        .disabled(butonDisabled)
        LeaderTableView(level: gameLevel)
      }
      .alert("Enter score alias", isPresented: $showAliasAlert) {
        TextField("Insert", text: $alias)
        Button("Save", role: .confirm, action: {
          let score = ScoreRecord(score: score, time: seconds, alias: alias, date: today, level: gameLevel)
          do {
            context.insert(score)
            try context.save()
          } catch {
            print("error saving score \(error.localizedDescription)")
          }
          showAliasAlert = false
          butonDisabled = true
        })
      }
    }
}

struct WinItem: View {
    var label: String
    var value: String
    var body: some View {
        VStack (alignment: .leading){
            Text("\(value)")
                .font(.largeTitle)
                .fontWeight(.bold)

          Text("\(label)")
                .font(.headline)
                .foregroundStyle(Color(white: 0.6))
        }
    }
}

#Preview {
  WinSheetView(seconds: 120, gameLevel: .beginner, score: 42.0)
        .environment(ThemeManager())
}
