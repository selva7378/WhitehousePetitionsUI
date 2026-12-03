# WhitehousePetitions (UIKit) 🏛️

An iOS petitions browser built with **UIKit**, **WebKit (`WKWebView`)**, and **Storyboards** as part of Paul Hudson's **100 Days of Swift** (Project 7).

WhitehousePetitions fetches live JSON feeds (`Codable`) across two tabs—**Most Recent** and **Top Rated**—inside independent `UINavigationController` stacks, supports keyword filtering and API credits attribution, and renders petition details in formatted, Dark Mode–aware HTML.

---

## 📱 App Scenarios

<table>
  <tr>
    <td align="center">
      <strong>Most Recent Tab (<code>petitions-1.json</code>)</strong><br />
      <img src="screenshots/most-recent.png" alt="WhitehousePetitions Most Recent Tab Screenshot" width="240" />
    </td>
    <td align="center">
      <strong>Top Rated Tab (<code>petitions-2.json</code>)</strong><br />
      <img src="screenshots/top-rated.png" alt="WhitehousePetitions Top Rated Tab Screenshot" width="240" />
    </td>
  </tr>
  <tr>
    <td align="center">
      <strong>Credits Alert (Challenge 1)</strong><br />
      <img src="screenshots/credits.png" alt="WhitehousePetitions Credits Alert Screenshot" width="240" />
    </td>
    <td align="center">
      <strong>Filter Prompt Alert (Challenge 2)</strong><br />
      <img src="screenshots/filter-prompt.png" alt="WhitehousePetitions Filter Prompt Screenshot" width="240" />
    </td>
  </tr>
  <tr>
    <td align="center">
      <strong>Filtered Results (<code>"federal" (13)</code>)</strong><br />
      <img src="screenshots/filtered.png" alt="WhitehousePetitions Filtered Results Screenshot" width="240" />
    </td>
    <td align="center">
      <strong>Formatted Petition Detail (Challenge 3)</strong><br />
      <img src="screenshots/detail.png" alt="WhitehousePetitions Detail WebView Screenshot" width="240" />
    </td>
  </tr>
</table>

---

## ✨ Features & Challenges Completed

- **Dual-Tab Architecture (`UITabBarController` + `UINavigationController`)**:
  - Tab 0 (**Most Recent**) is wired in `Main.storyboard` (`tag == 0`), loading `petitions-1.json`.
  - Tab 1 (**Top Rated**) is instantiated programmatically in `SceneDelegate` (`scene(_:willConnectTo:options:)`) from `"NavController"` with `UITabBarSystemItem.topRated` (`tag: 1`), loading `petitions-2.json`.
- **JSON Decoding & Error Handling (`Codable`)**: Decodes petition lists (`Petitions`, `Petition`) with `JSONDecoder` and displays a `"Loading error"` `UIAlertController` via `showError()` if fetching or decoding fails.
- **Challenge 1 — Credits Bar Button**:
  - Added a `"Credits"` `UIBarButtonItem` (`navigationItem.rightBarButtonItem`) that displays an alert crediting the **We The People API of the Whitehouse**.
- **Challenge 2 — Live Keyword Filtering & Reset**:
  - Maintains `petitions` (full feed) and `filteredPetitions` (displayed list) with a `"Filter"` `UIBarButtonItem` (`navigationItem.leftBarButtonItem`).
  - Matches user input case-insensitively across both petition titles and bodies (`localizedCaseInsensitiveContains`), updates the navigation title with the active query and match count, and includes a **"Show All"** action to reset.
- **Challenge 3 — Formatted HTML Detail Screen (`WKWebView`)**:
  - Formats `DetailViewController` with HTML-escaped headings, a decimal-formatted signature badge (`NumberFormatter`), newline-split `<p>` paragraphs, `-apple-system` typography, and adaptive Light/Dark Mode CSS (`prefers-color-scheme: dark`).

---

## 🛠 Tech Stack & Concepts

- **Language:** Swift 5
- **Frameworks:** UIKit, WebKit (`WKWebView`), Interface Builder (`Main.storyboard`)
- **Key Concepts:**
  - `UITabBarController`, `UINavigationController`, and `UITableViewController`
  - `SceneDelegate` (`scene(_:willConnectTo:options:)`) vs. `AppDelegate` lifecycle responsibilities
  - `JSONDecoder` & `Codable` models (`Petition`, `Petitions`)
  - `UIAlertController` text input (`addTextField()`) with `[weak self, weak ac]` capture lists
  - `WKWebView.loadHTMLString(_:baseURL:)` with responsive CSS

---

## 🚀 Getting Started

### Prerequisites

- macOS with Xcode installed
- iOS Simulator or physical iOS device

### Installation

1. **Clone the repository:**
   ```bash
   git clone https://github.com/selva7378/WhitehousePetitionsUI.git
   cd WhitehousePetitionsUI
   ```

2. **Open the project in Xcode:**
   ```bash
   open WhitehousePetitionsUI.xcodeproj
   ```

3. **Run the App:**
   - Select your target simulator or connected iOS device in Xcode.
   - Press `Cmd + R` to build and run.

---

## 📂 Project Structure

```text
WhitehousePetitionsUI/
├── WhitehousePetitionsUI.xcodeproj  # Xcode project configuration
├── WhitehousePetitionsUI/           # Source files
│   ├── AppDelegate.swift            # Application process lifecycle delegate
│   ├── SceneDelegate.swift          # Window lifecycle & Top Rated tab setup
│   ├── ViewController.swift         # Petitions table, feeds, Credits & Filter logic
│   ├── DetailViewController.swift   # Formatted WKWebView petition reader
│   ├── Petition.swift               # Codable Petition model
│   ├── Petitions.swift              # Codable root response wrapper
│   ├── Base.lproj/
│   │   ├── Main.storyboard          # Tab Bar, Navigation & Table View scenes
│   │   └── LaunchScreen.storyboard
│   ├── Assets.xcassets              # App icon & accent color
│   └── Info.plist                   # Scene manifest & bundle configuration
├── screenshots/                     # Scenario screenshots for documentation
│   ├── most-recent.png
│   ├── top-rated.png
│   ├── credits.png
│   ├── filter-prompt.png
│   ├── filtered.png
│   └── detail.png
└── README.md                        # Project documentation
```

---

## 👤 Author

- **Selva Ganesh** - [GitHub](https://github.com/selva7378)
