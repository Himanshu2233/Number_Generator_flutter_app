# Number Generator

[![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B?logo=flutter&logoColor=white)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-3.x-0175C2?logo=dart&logoColor=white)](https://dart.dev)
[![Platform](https://img.shields.io/badge/Platform-Android%20%7C%20iOS%20%7C%20Web-7A7A7A)](https://flutter.dev/multi-platform)

A simple and engaging Flutter number comparison game. Two random numbers are generated in every round, and the player must choose the greater one.

The game lasts for 10 rounds, then displays the final result: win, lose, or tie.

## Features

- Generates two distinct random numbers from 1 to 100
- 10-round game with live round progress
- Correct and incorrect answer counters
- Final win, lose, or tie result
- One-tap game reset
- Responsive Flutter UI
- Runs on Android, iOS, and web platforms

## How to Play

1. A pair of random numbers appears on the screen.
2. Select the number you believe is greater.
3. Complete all 10 rounds.
4. Compare your score with the incorrect-answer count.
5. Tap **Reset Game** to play again.

| Result | Condition |
| --- | --- |
| You Win! | Correct answers are greater than incorrect answers |
| You Lose! | Incorrect answers are greater than correct answers |
| It's a Tie! | Correct and incorrect answers are equal |

## Getting Started

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) 3.x or newer
- Dart SDK included with Flutter
- An emulator, simulator, or connected device

### Installation

```bash
git clone https://github.com/Himanshu2233/Number_Generator_flutter_app.git
cd Number_Generator_flutter_app
flutter pub get
flutter run
```

## Run for a Platform

```bash
flutter run -d chrome       # Web
flutter run -d android      # Android
flutter run -d ios          # iOS
```

## Testing

```bash
flutter test
flutter analyze
```

## Project Structure

```text
lib/
├── main.dart                    # Application entry point
├── app.dart                     # Root MaterialApp widget
└── pages/
    └── number_generator_page.dart  # Game UI and logic
android/                         # Android platform files
ios/                             # iOS platform files
web/                             # Web platform files
```

## Built With

- [Flutter](https://flutter.dev/)
- [Dart](https://dart.dev/)
- [material_ui](https://pub.dev/packages/material_ui)

## Contributing

Contributions are welcome.

1. Fork the repository.
2. Create a feature branch:
   ```bash
   git checkout -b feature/your-feature
   ```
3. Commit your changes.
4. Push the branch and open a pull request.

## Author

Created by [Himanshu2233](https://github.com/Himanshu2233).
