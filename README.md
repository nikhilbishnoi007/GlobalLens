# 🌍 GlobalLens

*See the world, clearly.*

GlobalLens is a cross-platform world news app built with Flutter. It brings top global headlines into one clean interface, organized by category, with an in-app reader and the ability to save articles for later.

---

## ✨ Features

- **Breaking News carousel** with auto-play and page indicator
- **Trending News** list on the home screen
- **Browse by category**: Business, Entertainment, General, Health, Science, Sports, Technology
- **"View All" screens** for Breaking and Trending news
- **In-app article reader** using WebView
- **Save news** (bookmarks) stored locally on the device
- **Pull to refresh** on the home screen
- **Cached images** for faster loading and less data usage
- **Loading, empty and error states** handled gracefully
- Secure API configuration using a `.env` file

---



## 🛠️ Tech Stack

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

---

## 📁 Project Structure

```
lib/
├── models/        # ArticleModel, CategoryModel, SliderModel, ...
├── services/      # API client, news / category / slider services, bookmarks
├── screens/       # Landing, Home, Category, All News, Article view, Saved
├── widgets/       # Reusable tiles and UI components
└── main.dart
```

---

## 🚀 Getting Started

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) installed
- A free API key from [newsapi.org](https://newsapi.org/register)
- Android Studio / VS Code with a device or emulator
- On Windows: **Developer Mode** enabled (required for Flutter plugins)

### Installation

1. **Clone the repository**

   ```bash
   git clone https://github.com/<your-username>/<your-repo>.git
   cd <your-repo>
   ```

2. **Install dependencies**

   ```bash
   flutter pub get
   ```

3. **Create a `.env` file** in the project root (next to `pubspec.yaml`):

   ```env
   NEWS_BASE_URL=https://newsapi.org/v2
   NEWS_API_KEY=your_api_key_here
   ```

   Use `.env.example` as a reference. Never commit your real `.env` file.

4. **Run the app**

   ```bash
   flutter run
   ```

   After editing `.env`, fully stop and restart the app (hot reload does not reload assets).

---

## 📦 Build a Release APK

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

Make sure `android/app/src/main/AndroidManifest.xml` contains:

```xml
<uses-permission android:name="android.permission.INTERNET"/>
```

---

## ⚠️ Notes

- The NewsAPI **free plan** is intended for development and testing, with a limit of about 100 requests per day and articles from roughly the last 30 days. Check their terms before publishing publicly, or switch to a paid plan or another provider.
- API keys bundled inside a mobile app can be extracted. For production, route requests through your own backend.

---



## 👨‍💻 Author

**Nikhil Sinwar**

- GitHub: [github.com/nikhilbishnoi007](https://github.com/nikhilbishnoi007)
- LinkedIn: [linkedin.com/in/nikhilbishnoi92568](https://linkedin.com/in/nikhilbishnoi92568)
- Portfolio: [updatedportfolio-iota.vercel.app](https://updatedportfolio-iota.vercel.app)

---

## 🙏 Acknowledgements

- News data provided by [NewsAPI](https://newsapi.org)
- Images and icons from Unsplash, Pexels and Flutter's Material Icons