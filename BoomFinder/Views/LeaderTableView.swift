//
//  LeaderTableView.swift
//  BoomFinder
//
//  Created by Manuel Gonzalez Lara on 16/12/26.
//
import SwiftUI
import SwiftData

struct LeaderTableView: View {
    @Environment(ThemeManager.self) private var themeManager

    private var level: BoomLevel

    init(level: BoomLevel) {
        self.level = level
    }

    @Query(
      sort: \ScoreRecord.score,
      order: .reverse,
    ) private var scores: [ScoreRecord]

    private var scoresFiltered: [ScoreRecord] { scores.filter { $0.level == level } }

    var body: some View {
        VStack(spacing: 0) {
            if scoresFiltered.isEmpty {
                ContentUnavailableView(
                    "The leaderboard is empty.",
                    systemImage: "exclamationmark.magnifyingglass",
                    description: Text("Nobody’s on the board yet"))

            } else {
                HStack {
                    Text("#")
                        .fontWeight(.heavy)
                        .padding(.horizontal)
                    Text("Alias")
                        .fontWeight(.heavy)
                        .frame(maxWidth: .infinity)
                    Text("Time")
                        .fontWeight(.heavy)
                        .frame(maxWidth: .infinity)
                    Text("Score")
                        .fontWeight(.heavy)
                        .frame(maxWidth: .infinity)
                }
                .frame(maxWidth: .infinity)
                .foregroundStyle(.background)
                .padding(.vertical, 8)
                .background {
                    themeManager.current.primary
                }
                //.opacity(scoresFiltered.isEmpty ? 0 : 1)

                ForEach(scoresFiltered.enumerated(), id: \.0) { index, record in
                    HStack {
                        Text("\(index+1)")
                            .padding(.horizontal)
                        Text("\(record.alias)")
                            .frame(maxWidth: .infinity)
                        Text("\(record.time)")
                            .frame(maxWidth: .infinity)
                        Text("\(record.score)")
                            .frame(maxWidth: .infinity)

                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 8)
                    .background(index % 2 == 0 ? themeManager.current.primary.mix(with: .white, by: 0.8) : themeManager.current.primary.mix(with: .white, by: 0.6))
                }
            }
        }
        .clipShape(
            RoundedRectangle(cornerRadius: 16)
        )
        .shadow(radius: 6, x: 0, y: 6)

    }
}

#Preview {
    LeaderTableView(level: .beginner)
        .padding()
        .environment(ThemeManager())
        .modelContainer(ScoreRecord.previewEmpty)
}
