# MineFinder

_MineFinder is a modern take on the classic Minesweeper puzzle game, built using SwiftUI for iOS and macOS. Test your logic and strategy as you uncover tiles and avoid hidden bombs!_

## Features

- 🎮 Classic Minesweeper Gameplay: Open tiles, avoid booms, and mark suspected danger zones.
- ⚙️ Customizable Board Size: Adjust rows and columns in settings.
- 🧨 Difficulty Selection: Switch between Beginner, Medium, or Expert with dynamic boom counts (via BoomLevel).
- 📊 Leaderboard & Score Tracking: Track your scores and compete by difficulty level.
- 🗂 Persistent High Scores: Scores are saved using SwiftData.
- 🏆 Modern SwiftUI Interface: Settings use steppers and pickers for a smooth experience.
- 🎨 Themed Appearance: Clean, adaptable interface with light/dark themes.
- ⏱ In-Game Timer: See how fast you can clear the board.

## Screenshots

![Recording](screenshots/video1.mp4)
 
![App screenshot](screenshots/screenshot.png)


## Getting Started

### Prerequisites

- Xcode 15 or later
- Swift 5.9+
- iOS 17+ or macOS 14+

### Installation

1. Clone the repository:

   ```sh
   git clone https://github.com/manuglez/BoomFinder.git
   ```

2. Open the project in Xcode:

   ```sh
   open BoomFinder.xcodeproj
   ```

### Gameplay

* Tap a tile to reveal it. If it's a bomb, the game ends!
* Long-press a tile to mark it as containing a bomb (🚩).
* The number on a tile indicates how many bombs are adjacent to it.
* Clear all non-bomb tiles to win.
* Use the settings screen (top-right slider icon) to adjust the board size or difficulty.


### Contact

For feedback and support, contact manu.gonla@gmail.com.