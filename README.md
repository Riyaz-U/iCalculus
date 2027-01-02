# iCalculus

A simple calculator for iPhone, built with SwiftUI. It is my first iOS project, made to learn Swift and SwiftUI.

| Light | Dark | Error |
|---|---|---|
| <img src="screenshots/light.png" width="240" alt="Light mode showing 2 + 3 × 4"> | <img src="screenshots/dark.png" width="240" alt="Dark mode showing the result 3.5"> | <img src="screenshots/error.png" width="240" alt="Error shown after dividing by zero"> |

## Features

- Add, subtract, multiply and divide
- Follows the order of operations: `2 + 3 × 4 =` gives `14`
- Shows the whole calculation as you type
- Decimal and negative results
- Shows `Error` when you divide by zero
- Light and dark mode
- VoiceOver labels for the keys

Version 1 has no decimal point key, history or scientific functions.

## Requirements

- Xcode 27.3 or later
- iOS 27.3 or later

## Run it

1. Clone the repository:
   ```bash
   git clone https://github.com/Riyaz-U/iCalculus.git
   ```
2. Open `iCalculus.xcodeproj` in Xcode.
3. Choose an iPhone simulator and press **⌘R**.

Press **⌘U** to run the tests.

## How it works

| File | What it does |
|---|---|
| `ContentView.swift` | Lays out the display and the keypad |
| `Display.swift` | Shows the calculation, result or error |
| `Key.swift` | Draws one key and its pressed effect |
| `CalculatorState.swift` | Stores the calculation and handles each key press |
| `Calculus.swift` | Works out the result |
| `Token.swift` | Lists the keys |
| `TokenType.swift` | Represents a number or an operator, and formats it for the display |

When you press `=`, `Calculus` goes through the calculation twice, from left to right: first for `×` and `÷`, then for `+` and `−`.
