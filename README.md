# Algorithm Visualizer App

![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)
![Android](https://img.shields.io/badge/Android-3DDC84?style=for-the-badge&logo=android&logoColor=white)

A Flutter app for learning sorting algorithms visually. It shows [how each algorithm sorts data step by step] and loads the description, example code and time/space complexity from a custom REST API.

> Built in [year] as a [university / personal] project, before I used Git, so the history starts with the first upload.

## Demo

![Demo](docs/demo.gif)

## Features

- [Visualizes sorting algorithms: Bubble Sort, Selection Sort, ... list the ones you really have]
- [Controls: speed, array size, start / pause / reset, if the app has them]
- Shows the description, example code, and time and space complexity of each algorithm
- Loads algorithm data from the backend over HTTP

## Tech Stack

- Flutter and Dart
- REST API client ([http / dio, whichever you used])
- Backend: [Algorithm Visualizer Backend](https://github.com/alia-dd/algorithm-visualizer-backend) (Node.js, Express, MongoDB)

## Getting Started

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install)
- An Android emulator or a phone
- The backend running locally or deployed (see the backend README)

### Installation

```bash
git clone https://github.com/alia-dd/algorithm-visualizer-app.git
cd algorithm-visualizer-app
flutter pub get
```

### Configure the API address

Set the backend URL in `[path to the file, e.g. lib/config.dart]`:

```dart
const String baseUrl = 'http://10.0.2.2:5000'; // Android emulator -> your computer
```

On a real phone, use your computer's local IP address or the deployed backend URL.

### Run

```bash
flutter run
```

## Project Structure

```
lib/
├── [main.dart]
├── [screens/]
├── [widgets/]
├── [models/]
└── [services/]
```

*(Replace with your real folders.)*

## How the Visualization Works

[2 to 4 sentences: how the array is drawn, how each step is shown, e.g. "The sorting runs step by step and every swap updates the bars on screen."]

## Future Improvements

- [Add more algorithms (merge sort, quick sort, ...)]
- [Add tests]
- [Deploy the backend]

## Author

Alia Daahir Mohamed · [LinkedIn](https://www.linkedin.com/in/alia-daahir-mohamed-02b1b6343/)