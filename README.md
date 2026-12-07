# GlobalLens

*See the world, clearly.*

[![Flutter](https://img.shields.io/badge/Flutter-02569B?logo=flutter&logoColor=white)](https://flutter.dev/)
[![Dart](https://img.shields.io/badge/Dart-0175C2?logo=dart&logoColor=white)](https://dart.dev/)
[![NewsAPI](https://img.shields.io/badge/Data-NewsAPI-orange)](https://newsapi.org)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

GlobalLens is a cross-platform world news app built with Flutter. It brings top global headlines into one clean interface, organized by category, with an in-app reader and the ability to save articles for later.

## Table of Contents

- [Features](#features)
- [Tech Stack](#tech-stack)
- [Project Structure](#project-structure)
- [Getting Started](#getting-started)
- [Configuration](#configuration)
- [Build a Release APK](#build-a-release-apk)
- [Troubleshooting](#troubleshooting)
- [Production Notes](#production-notes)
- [Contributing](#contributing)
- [License](#license)
- [Author](#author)
- [Acknowledgements](#acknowledgements)

## Features

- **Breaking News carousel** with auto-play and page indicator
- **Trending News** list on the home screen
- **Browse by category**: Business, Entertainment, General, Health, Science, Sports, Technology
- **"View All" screens** for Breaking and Trending news
- **In-app article reader** using WebView
- **Saved news** (bookmarks) stored locally on the device
- **Pull to refresh** on the home screen
- **Cached images** for faster loading and lower data usage
- **Loading, empty and error states** handled gracefully
- **Secure API configuration** using a `.env` file

## Tech Stack

| Purpose | Technology |
|---|---|
| Framework | Flutter, Dart |
| News data | [NewsAPI](https://newsapi.org) (REST) |
| Networking | `http` |
| Config / secrets | `flutter_dotenv` |
| Image caching | `cached_network_image` |
| Carousel | `carousel_slider`, `smooth_page_indicator` |
| Article reader | `webview_flutter` |
| Local storage | `shared_preferences` |
| App icon | `flutter_launcher_icons` |

## Project Structure

```
lib/
├── models/      # ArticleModel, CategoryModel, SliderModel, ...
├── services/    # API client, news / category / slider services, bookmarks
├── screens/     # Landing, Home, Category, All News, Article view, Saved
├── widgets/     # Reusable tiles and UI components
└── main.dart
```

## Getting Started

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) (stable channel)
- A free API key from [newsapi.org](https://newsapi.org/register)
- Android Studio or VS Code with a device or emulator
- On Windows: **Developer Mode** enabled (required for Flutter plugins)

### Installation

```bash
# 1. Clone the repository
git clone https://github.com/nikhilbishnoi007/GlobalLens.git

# 2. Go to project root
cd GlobalLens/app

# 3. Install dependencies
flutter pub get

# 4. Create your .env file (see Configuration below)

# 5. Run the app
flutter run
```

## Configuration

Create a `.env` file in the project root (next to `pubspec.yaml`):

```env
NEWS_BASE_URL=https://newsapi.org/v2
NEWS_API_KEY=your_api_key_here
```

- Keep a `.env.example` in the repo with placeholder values, and add `.env` to `.gitignore`. **Never commit your real key.**
- The `.env` file must be listed under `assets` in `pubspec.yaml`:

```yaml
flutter:
  assets:
    - .env
```

- After editing `.env`, fully stop and restart the app (hot reload does not reload assets).

## Build a Release APK

```bash
flutter clean
flutter pub get
flutter build apk --release
```

The APK is generated at `build/app/outputs/flutter-apk/app-release.apk`.

For smaller per-device APKs:

```bash
flutter build apk --split-per-abi
```

Make sure `android/app/src/main/AndroidManifest.xml` contains the internet permission:

```xml
<uses-permission android:name="android.permission.INTERNET"/>
```

## Troubleshooting

| Problem | Fix |
|---|---|
| Plugin build fails on Windows | Enable **Developer Mode** in Windows settings |
| API key or base URL is not picked up | Fully restart the app after editing `.env` |
| News does not load in the release build | Check the `INTERNET` permission in `AndroidManifest.xml` |
| API returns `429` (too many requests) | The free NewsAPI limit is reached, wait or upgrade the plan |

## Production Notes

- The NewsAPI **free plan** is meant for development and testing, with a limit of about 100 requests per day and articles from roughly the last 30 days. Check their terms before publishing publicly, or switch to a paid plan or another provider.
- API keys bundled inside a mobile app can be extracted. For production, route requests through your own backend and keep the key on the server.

## Contributing

Contributions are welcome.

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/your-feature`)
3. Commit your changes (`git commit -m "Add your feature"`)
4. Push the branch (`git push origin feature/your-feature`)
5. Open a pull request

## License

Distributed under the [MIT License](LICENSE).

## Author

**Nikhil Sinwar**

- GitHub: [github.com/nikhilbishnoi007](https://github.com/nikhilbishnoi007)
- LinkedIn: [linkedin.com/in/nikhilbishnoi92568](https://linkedin.com/in/nikhilbishnoi92568)
- Portfolio: [personal-portfolio-nine-sigma-61.vercel.app](https://personal-portfolio-nine-sigma-61.vercel.app)

## Acknowledgements

- News data provided by [NewsAPI](https://newsapi.org)
- Images and icons from Unsplash, Pexels and Flutter's Material Icons