# ReturnIt

**A privacy-first lost & found and ownership verification platform.**

ReturnIt helps people recover lost belongings. Users can report items they have lost or found, search for items, and see possible matches. If someone believes a found item is theirs, they submit a claim with proof of ownership, which is reviewed before the item is returned.

> Its defining idea: **finding a possible match is not the same as proving ownership.**

This repository contains the **Flutter mobile application**. The full project also includes a web application, a backend/API and a database that the mobile app and website will share.

---

## Current progress

| Feature | Status |
|---|---|
| Splash screen (with Lottie loading animation) | Done |
| Onboarding (3 screens) | Done |
| Login screen with form validation | Done |
| Sign up screen with form validation | Done |
| Dashboard | Placeholder |
| Lost and found item reporting | Planned |
| Item search and matching | Planned |
| Ownership verification and claims | Planned |
| Notifications and messaging | Planned |
| Admin dashboard (web) | Planned |

> Login and sign up are currently front-end only. They validate input and move between screens, but there is no backend yet.

---

## Main features (planned for the full project)

1. **User authentication**: register, log in and log out.
2. **Lost and found reporting**: report items with details and an optional photo.
3. **Item search and matching**: search, filter and see possible matches.
4. **Ownership verification and claims**: submit evidence, with review by an admin.
5. **Notifications and messaging**: updates on claims and returns.
6. **Admin dashboard**: manage users, reports and claims.

---

## App flow

```
Splash  ->  Onboarding (3 screens)  ->  Login  <->  Sign up
                                          |
                                          v
                                      Dashboard
```

---

## Project structure

```
lib/
├── constants/
│   └── app_colors.dart                 # shared colour palette
├── model/
│   ├── login_model.dart                # login data and validation
│   ├── onboarding_model.dart           # onboarding slide content
│   └── signup_model.dart               # sign up data and validation
├── pages/
│   ├── splashscreen_page.dart
│   ├── onboarding_page.dart
│   ├── login_page.dart
│   ├── signup_page.dart
│   └── dashboard_page.dart
├── widgets/
│   ├── auth_header_widget.dart
│   ├── custom_text_field_widget.dart
│   ├── onboarding_illustration_widget.dart
│   ├── onboarding_indicator_widget.dart
│   ├── onboarding_slide_widget.dart
│   └── primary_button_widget.dart
├── app.dart                            # MaterialApp setup
└── main.dart                           # entry point
```

---

## Built with

- [Flutter](https://flutter.dev) and Dart
- [google_fonts](https://pub.dev/packages/google_fonts) (DM Sans and DM Serif Display)
- [lottie](https://pub.dev/packages/lottie) (splash screen loading animation)

---

## Getting started

**Requirements:** Flutter installed, with a Dart SDK that matches `pubspec.yaml`, and an emulator or a connected device.

```bash
# 1. Clone the repository
git clone https://github.com/Nitant454/ReturnIt-Mobile-Application.git
cd ReturnIt-Mobile-Application

# 2. Install dependencies
flutter pub get

# 3. Run the app
flutter run
```

---

## Design

The UI follows a Figma prototype. The main colours are:

| Colour | Hex |
|---|---|
| Background | `#F0F0EC` |
| Orange (primary) | `#FF6545` |
| Green | `#C9F45B` |
| Navy | `#24456B` |
| Pink | `#D9939A` |
| Grey (text) | `#929292` |

---

## Author

**Nitant Ghimire**