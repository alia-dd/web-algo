# WebAlgo

![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)
![Android](https://img.shields.io/badge/Android-3DDC84?style=for-the-badge&logo=android&logoColor=white)

A Flutter app for learning how sorting algorithms work. WebAlgo animates changes to an array and loads algorithm explanations, code examples, and complexity information from a REST API.

The first app version in this repository was committed in December 2026.

## What you can explore

- Interactive visualizations for bubble sort, insertion sort, selection sort, merge sort, and quicksort.
- Animated bars that highlight the values being processed, including the pivot in quicksort.
- Shuffled arrays of 5 to 23 values, with controls to resize, regenerate, and sort them.
- A **Description** tab, a syntax-highlighted **Code** tab, and time complexity in the algorithm header.
- Light and dark themes that you can switch from the navigation drawer.

The hosted catalog also includes counting sort and radix sort. You can read their explanations and code examples, and their animation area displays **Coming soon**.

## Screenshots

| Splash screen | Home | Sorting catalog |
| --- | --- | --- |
| <img src="assets/snapshot/1.jpeg" alt="WebAlgo splash screen" width="200"> | <img src="assets/snapshot/2.jpeg" alt="Home screen with the Sorting Algorithms button" width="200"> | <img src="assets/snapshot/3.jpeg" alt="Sorting catalog with algorithm cards" width="200"> |

| Bubble sort description | Bubble sort code | Bubble sort in progress |
| --- | --- | --- |
| <img src="assets/snapshot/4.jpeg" alt="Bubble sort bars and explanation" width="200"> | <img src="assets/snapshot/5.jpeg" alt="Bubble sort code example with line numbers" width="200"> | <img src="assets/snapshot/6.jpeg" alt="Bubble sort running with two highlighted bars in a 23-value array" width="200"> |

## Tech stack

- Flutter and Dart for the app, UI, and sorting animations.
- Dart's `http` package for requests to the REST API.
- Node.js, Express, and MongoDB for the catalog. [Backend repository](https://github.com/alia-dd/algorithm-visualizer-backend)

## Run locally

Install Flutter with a Dart SDK compatible with `^3.8.1`. Set up the Android SDK, then start an Android emulator or connect an Android phone with USB debugging enabled. [Flutter installation guide](https://docs.flutter.dev/install)

```sh
git clone https://github.com/alia-dd/web-algo.git
cd web-algo
flutter pub get
flutter run
```

### Configure the API address

The app fetches the catalog at startup with a `GET /` request to `https://algorithm-visualizer-backend-ej3i.onrender.com`. The hosted API is the default. To use another deployment, set `ApiService.baseUrl` to its HTTPS URL. [API service](lib/services/api_service.dart)

For a backend running on your computer, use the host alias `10.0.2.2` and your server's port from the Android emulator. A physical phone needs a reachable address, such as your computer's LAN IP when both devices are on the same network. A local server that only serves HTTP may require a debug-only Android network security configuration. [Emulator networking](https://developer.android.com/studio/run/emulator-networking-address) · [Android network security configuration](https://developer.android.com/privacy-and-security/security-config#CleartextTrafficPermitted)

## Try a visualization

1. Open **Sorting Algorithms** on the home screen and choose an algorithm.
2. Use **−** and **+** to change the array size, or tap the refresh icon to generate new values.
3. For an algorithm with a visualization, tap **Start** to watch the sort. Switch between **Description** and **Code** to follow the algorithm.

## Project structure

| Path | Purpose |
| --- | --- |
| [`lib/main.dart`](lib/main.dart) | App entry point and startup loading |
| [`lib/pages/`](lib/pages/) | Home, navigation drawer, sorting catalog, and algorithm details |
| [`lib/methods/`](lib/methods/) | Sorting implementations and catalog loading |
| [`lib/Animation/`](lib/Animation/) | Bars, highlights, and algorithm-specific animations |
| [`lib/services/`](lib/services/) | HTTP requests to the catalog API |
| [`lib/theme/`](lib/theme/) and [`lib/utility/`](lib/utility/) | Light and dark themes and shared widgets |
| [`assets/snapshot/`](assets/snapshot/) | Android screenshots used in this README |

## How the animations work

Each sorting method streams `SortingStep` objects containing copies of the array and any indices the UI needs to highlight. The sorting screen turns each snapshot into bars. Merge sort marks where the array splits, and quicksort highlights its current pivot.

## Improvement ideas

- Add a retry button and an empty catalog message. A failed request can currently leave the sorting catalog showing a spinner.
- Implement counting sort and radix sort animations. Disable **Start** on entries with no visualization so they cannot fall back to running merge sort.
- Add pause, single-step, and speed controls so learners can inspect individual comparisons and swaps.
- Offer code examples in Python, Java, and Dart alongside the current JavaScript examples. Add a language selector in the **Code** tab and use syntax highlighting for the selected language.
- Let learners reuse the same input array across algorithms and compare their comparison counts. A bar-color legend would explain what highlighted values represent.
- Show time and space complexity together in the description so learners can compare both costs.
- Replace the starter counter test with tests for sorting results, opening an algorithm, and handling a failed catalog request.
- Expand the catalog with searching, pathfinding, and graph visualizations, which are currently marked **Coming Soon**.

## Author

Alia Daahir Mohamed · [LinkedIn](https://www.linkedin.com/in/alia-daahir-mohamed-02b1b6343/)

## License

[Apache License 2.0](LICENSE)
