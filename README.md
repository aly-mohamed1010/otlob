# Otlob — Mobile Ordering & E-Commerce App

![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B?logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-3.x-0175C2?logo=dart&logoColor=white)
![State Management](https://img.shields.io/badge/State_Management-BLoC_%2F_Cubit-D61355)
![Platform](https://img.shields.io/badge/Platform-Android_%7C_iOS_%7C_Web_%7C_Desktop-success)

> **Otlob** is a cross-platform mobile ordering and shopping application built with **Flutter** and **BLoC/Cubit**. It delivers a smooth end-to-end user journey—from swipeable onboarding and authentication to live REST API product browsing, detailed item previews, real-time shopping cart management, user profiles, and persistent Light/Dark mode theming.

![Otlob Portfolio Showcase](screenshots/00_portfolio_showcase.png)

---

## Key Features

- **Onboarding & Authentication:** Illustrated swipeable onboarding flow and draggable bottom-sheet Sign Up / Login forms with input validation and secure token storage.
- **Dynamic Product Catalog & Details:** Responsive 2-column product grid powered by REST API integration (`Dio`), featuring cached network imagery, ratings, stock indicators, and sliver-based detail views.
- **Interactive Shopping Cart:** Real-time item addition, removal, cart clearing, empty-state feedback, and automatic order total calculation managed via `CartCubit`.
- **User Profile & Personalization:** Dedicated profile and settings screens with instant **Light / Dark Mode** switching persisted locally via `SharedPreferences`.

---

## App Screenshots

### Onboarding & Authentication
| Splash Screen | Onboarding 1 | Onboarding 2 | Sign Up | Login |
| :---: | :---: | :---: | :---: | :---: |
| <img src="screenshots/01_splash_screen.png" width="160" alt="Splash Screen" /> | <img src="screenshots/02_onboarding_1.png" width="160" alt="Onboarding 1" /> | <img src="screenshots/03_onboarding_2.png" width="160" alt="Onboarding 2" /> | <img src="screenshots/04_auth_sign_up.png" width="160" alt="Sign Up" /> | <img src="screenshots/05_auth_login.png" width="160" alt="Login" /> |

### Catalog, Cart, Profile & Dark Mode
| Home Catalog | Product Details | Cart (Populated) | Cart (Empty) |
| :---: | :---: | :---: | :---: |
| <img src="screenshots/06_home_catalog.png" width="190" alt="Home Catalog" /> | <img src="screenshots/07_product_details.png" width="190" alt="Product Details" /> | <img src="screenshots/08_cart_populated.png" width="190" alt="Populated Cart" /> | <img src="screenshots/12_cart_empty.png" width="190" alt="Empty Cart" /> |

| User Profile | Settings (Light Mode) | Settings (Dark Mode) |
| :---: | :---: | :---: |
| <img src="screenshots/09_profile.png" width="190" alt="User Profile" /> | <img src="screenshots/10_settings_light.png" width="190" alt="Settings Light" /> | <img src="screenshots/11_settings_dark.png" width="190" alt="Settings Dark" /> |

---

## Tech Stack & Packages

- **Framework:** [Flutter](https://flutter.dev/) & [Dart](https://dart.dev/)
- **State Management:** [`flutter_bloc`](https://pub.dev/packages/flutter_bloc) (Cubit architecture)
- **Networking:** [`dio`](https://pub.dev/packages/dio)
- **Responsive UI:** [`flutter_screenutil`](https://pub.dev/packages/flutter_screenutil)
- **Local & Secure Storage:** [`shared_preferences`](https://pub.dev/packages/shared_preferences), [`flutter_secure_storage`](https://pub.dev/packages/flutter_secure_storage)
- **Image Caching & UI Components:** [`cached_network_image`](https://pub.dev/packages/cached_network_image), [`onboarding`](https://pub.dev/packages/onboarding), [`awesome_dialog`](https://pub.dev/packages/awesome_dialog)

---

## Project Structure

```text
lib/
├── core/
│   ├── networking/          # API error handling & error models
│   └── utils/               # Assets, caching helpers, routing & dialogs
├── features/
│   ├── auth/                # Sign In / Sign Up UI, AuthRepo & SignInCubit
│   ├── cart/                # CartView & CartCubit state management
│   ├── presentation/        # HomeView catalog & ProductsCubit
│   ├── profile/             # ProfileView, UserModel & ProfileCubit
│   └── settings/            # SettingsView & persistent ThemeCubit
├── models/                  # Product data models
├── details_view.dart        # Sliver-based ProductDetailsView
├── nav_bar.dart             # Floating bottom navigation bar
├── on_boarding_view.dart    # Swipeable onboarding screens
├── otlob_app.dart           # Root MaterialApp, routes & Light/Dark themes
└── main.dart                # Application entry point
```

---

## Getting Started

1. **Clone the repository**
   ```bash
   git clone https://github.com/aly-mohamed1010/otlob.git
   cd otlob
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   flutter run
   ```
