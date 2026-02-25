# 🌍 Flutter Task — Bundles Turkey

A Flutter eSIM bundle purchasing app built as part of a technical assessment. Allows users to browse, filter, and purchase eSIM data bundles for Turkey.

---

## 📱 Screenshots

| Splash Screen | Bundles Screen | Cart Screen |
|---|---|---|
| Add your screenshot here | Add your screenshot here | Add your screenshot here |

---

## 🎥 Demo Video

[▶️ Watch Demo](your-video-link-here)

---

## ✨ Features

- Browse 8 eSIM bundles for Turkey
- Filter by **All / Standard / Unlimited**
- Add bundles to cart with quantity controls
- Live cart summary with running total
- Dedicated Cart screen with all added items
- Regional & Global plan listings
- Gradient UI (`#329CFB → #15D59D`)

---

## 🏗️ Architecture

Built with **Stacked MVVM Architecture**

```
lib/
├── app/              # Routing, DI, Colors
├── models/           # Bundle, CartItem
├── services/         # CartService (ChangeNotifier)
├── ui/
│   ├── views/        # StartupView, BundlesView, CartView
│   └── widgets/      # BundleCard, FilterChipRow, CartBottomBar
└── main.dart
```

- **State Management:** Provider via Stacked
- **Navigation:** Stacked NavigationService
- **DI:** GetIt via Stacked locator
- **Null Safety:** ✅ Enabled

---

## 🛠️ Tech Stack

| Tool | Version |
|------|---------|
| Flutter | 3.19.x |
| Dart | 3.3.x |
| Stacked | ^3.4.0 |
| Stacked Services | ^1.1.0 |

---

## 🚀 Getting Started

```bash
# Clone the repo
git clone https://github.com/Zahra-Dua/Zahra-Dua-flutter_task_duazahra.git
cd Zahra-Dua-flutter_task_duazahra

# Install dependencies
flutter pub get

# Generate Stacked code
dart run build_runner build --delete-conflicting-outputs

# Run the app
flutter run
```

---

## 👩‍💻 Author

**Dua Zahra**  
[GitHub](https://github.com/Zahra-Dua)
