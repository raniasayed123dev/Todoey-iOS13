# Todoey ✓

![Platform](https://img.shields.io/badge/Platform-iOS%2013.0%2B-blue)
![Swift](https://img.shields.io/badge/Swift-5.0-orange)
![UIKit](https://img.shields.io/badge/Framework-UIKit-lightgrey)
![Database](https://img.shields.io/badge/Database-RealmSwift-purple)
![CocoaPods](https://img.shields.io/badge/Dependencies-CocoaPods-red)

A native iOS task management app built with **Swift**, **UIKit**, and **RealmSwift** that helps you organize to-do items into custom categories with local data persistence, swipe-to-delete actions, dynamic search, and flat-color styling.

---

## Features

- **Category Organization** — Create and manage custom categories to group related tasks.
- **Task Management** — Add to-do items inside any category using modal alerts (`UIAlertController`) and toggle completion status with checkmark indicators.
- **Local Data Persistence** — Store categories and items locally with **RealmSwift**, using one-to-many relationships (`List<Item>` and `LinkingObjects`).
- **Swipe-to-Delete** — Delete both categories and tasks smoothly via a reusable `SwipTableViewController` superclass powered by **SwipeCellKit**.
- **Search & Filter** — Search items dynamically (case- and diacritic-insensitive) using `UISearchBarDelegate` and Realm queries.
- **Dynamic Color Styling** — Style category rows with flat colors and automatic contrast-adjusted text colors using **ChameleonFramework**.

---

## Tech Stack & Dependencies

| Tool / Library | Version | Purpose |
| --- | --- | --- |
| **Swift** | `5.0` | Primary programming language |
| **UIKit / Storyboards** | iOS `13.0+` | User interface and navigation |
| **RealmSwift** | `20.0.3` | Local object database and querying |
| **SwipeCellKit** | `2.7.1` | Swipe-to-delete table view cells |
| **ChameleonFramework/Swift** | `2.1.0` (`swift5` branch) | Flat colors and automatic text contrast |
| **CocoaPods** | `1.16.2` | Third-party dependency management |

---

## Project Structure

```text
Todoey-iOS13/
├── Podfile
├── Podfile.lock
├── Todoey.xcworkspace
├── Todoey.xcodeproj
└── Todoey/
    ├── AppDelegate.swift
    ├── Info.plist
    ├── Controller/
    │   ├── CategoryViewController.swift      # Displays and manages task categories
    │   ├── ToDoListViewController.swift      # Displays, toggles, adds, and searches items
    │   └── SwipTableViewController.swift     # Shared SwipeCellKit base controller
    ├── Data Model/
    │   ├── Category.swift                    # Realm Object with List<Item>
    │   └── Item.swift                        # Realm Object with LinkingObjects to Category
    ├── Views/
    │   └── Base.lproj/
    │       └── Main.storyboard
    └── Supporting/
        ├── Assets.xcassets/
        └── Base.lproj/
            └── LaunchScreen.storyboard
```

---

## Getting Started

### Prerequisites

- macOS with **Xcode** installed
- **CocoaPods** (`sudo gem install cocoapods`)

### Installation

1. **Clone the repository:**
   ```bash
   git clone https://github.com/raniasayed123dev/Todoey-iOS13.git
   cd Todoey-iOS13
   ```

2. **Install dependencies:**
   ```bash
   pod install
   ```

3. **Open the workspace in Xcode:**
   ```bash
   open Todoey.xcworkspace
   ```
   > **Note:** Always open `Todoey.xcworkspace` (not `Todoey.xcodeproj`) so that CocoaPods frameworks load correctly.

4. **Build and run** on an iOS Simulator or physical device running iOS 13.0 or later.

---

## Architecture

This app follows the **MVC (Model-View-Controller)** pattern:

- **Models** (`Category`, `Item`) define Realm `Object` schemas and relationships.
- **Views** (`Main.storyboard`, `LaunchScreen.storyboard`) handle table layouts, navigation, and search bar UI.
- **Controllers** manage user interactions and Realm read/write transactions, sharing swipe-to-delete behavior through inheritance from `SwipTableViewController`.

---

## Acknowledgements

- Companion project completed as part of [The App Brewery's Complete iOS Development Bootcamp](https://www.appbrewery.co/).

## Author

- **Rania Sayed** — [@raniasayed123dev](https://github.com/raniasayed123dev)
