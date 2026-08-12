# Paris Store - Paris Store

This project is an Arabic RTL e-commerce store interface built using **Flutter and Dart**, featuring product browsing, product details, local search, shopping cart, favorites, notifications, and informational pages such as the Privacy Policy, Terms & Conditions, About the App, and Contact & Support.

## Project Description

A front-end store application that uses static **mock data** within the app and does not connect to an external API or real database. The goal is to provide a complete and visually engaging shopping experience with support for **light and dark modes**, the **Arabic language**, and **right-to-left (RTL) layout**.

## Main Pages & Interfaces

* Home
* Product Details
* Search
* Cart
* Favorites
* Settings
* Privacy Policy, Terms & Conditions, and About
* Support / Contact Us

## App Setup

### 1. Install dependencies:

```bash
flutter pub get
```

### 2. Run tests:

```bash
flutter test
```

### 3. Run the application locally:

```bash
flutter run
```

### 4. Run on Web or specific devices:

```bash
flutter run -d chrome
flutter run -d android
flutter run -d ios
```

## Technical Notes

* Global application state is managed using **AppState** and **Provider**.
* Product data is stored in `mock_data.dart`.
* Search works locally using static data, with Arabic language support and simplified text normalization.
* Product details are compatible with the Arabic color names provided by the model data.

## Work Completed in This Stage

* Visually improved the Support / Contact page with fixed contact buttons for both light and dark interfaces.
* Improved the search experience, including flexible empty-state results.
* Improved the Product Details page by mapping Arabic product colors to appropriate visible colors.
* Improved the Home page, application logo, and slider.
* Improved the Terms, Privacy Policy, and About pages.
* Added internal documentation in Arabic for the current interface and implementation.

## 👨‍💻 Development & Design

**Mohammed Mojeeb Bishr**

---

## 📞 Contact

* +967 772062777
* +967 782807337
