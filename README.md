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
<table>
   <tr>
      <td> <img src="screenshots/main1.png" alt="Main" width="300"> </td>
      <td> <img src="screenshots/leaderboard-beginner.png" alt="ld-beginner" width="300"> </td>
      <td> <img src="screenshots/leaderboard-medium.png" alt="ld-medium" width="300"> </td>
      <td> <img src="screenshots/leaderboard-expert.png" alt="ld-expert" width="300"> </td>
      <td> <img src="screenshots/settings.png" alt="ld-expert" width="300"> </td>
      <td> <img src="screenshots/game-win.png" alt="win" width="300"> </td>
      <td> <img src="screenshots/game-lost.png" alt="lost" width="300"> </td>
   </tr>
   <tr>
      <td> Main </td>
      <td> Leaderboard Beginner </td>
      <td> Leaderboard Medium </td>
      <td> Leaderboard Expert </td>
      <td> Settings </td>
      <td> Win </td>
      <td> Lost </td>
   </tr>
</table>

## Demo Recordings



https://github.com/user-attachments/assets/a3a7a342-fa48-4a4b-9b44-2e6b9987fc34



https://github.com/user-attachments/assets/cf15e1b0-661b-42e7-b16d-3b97b4979ae6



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
