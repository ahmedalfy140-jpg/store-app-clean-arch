# STYLE – Fashion Store App

A Flutter fashion shopping application designed to provide a simple and smooth online shopping experience. Users can explore fashion categories, browse products, view product details, save favorites, manage their shopping cart, and access their profile.

The app is built with **Flutter and Dart**, follows **Clean Architecture**, and uses **BLoC/Cubit** for state management.

## Screenshots

### Onboarding and Authentication

| Onboarding | Login | Sign Up |
|---|---|---|
| ![Onboarding](screenshots/onboarding_trendy_fashion.jpg) | ![Login](screenshots/login.jpg) | ![Sign Up](screenshots/signup.jpg) |

### Shopping Experience

| Home | Categories |
|---|---|
| ![Home](screenshots/home.jpg) | ![Categories](screenshots/categories.jpg) |

![Product Details](screenshots/product_details.jpg)

### Cart and Favorites

| Shopping Cart | Favorites |
|---|---|
| ![Shopping Cart](screenshots/shopping_cart.jpg) | ![Favorites](screenshots/favorites.jpg) |

### Profile

| Profile | Logout Confirmation |
|---|---|
| ![Profile](screenshots/profile.jpg) | ![Logout](screenshots/profile_logout.jpg) |

## Features

- **Onboarding**
  - Introductory screens for new users.
- **Authentication**
  - User registration and login with Firebase Authentication.
- **Product Browsing**
  - Browse products from the home screen.
  - Explore products by category.
  - View product information and details.
- **Favorites**
  - Add products to favorites.
  - View saved favorite products.
- **Shopping Cart**
  - Add products to the cart.
  - Review cart items and total price.
- **Profile**
  - View and manage the user profile.
  - Select a profile image using the device gallery.
  - Store profile images with Firebase Storage.

## Tech Stack

- **Flutter & Dart**
- **Clean Architecture**
- **BLoC / Cubit** — state management
- **Firebase Authentication** — user authentication
- **Firebase Storage** — profile image storage
- **Dio** — HTTP client
- **Image Picker** — selecting profile images
- **Introduction Screen** — onboarding experience

## Architecture

The project follows Clean Architecture and separates responsibilities into three layers:

- **Presentation Layer:** Screens, widgets, Cubits, and states.
- **Domain Layer:** Entities, repository contracts, and use cases.
- **Data Layer:** Models, data sources, and repository implementations.

The codebase is organized by features to keep related functionality grouped and maintainable.

## Getting Started

### Prerequisites

- Flutter SDK
- Dart SDK compatible with the project's Flutter version
- Android Studio or VS Code
- A Firebase project

### 1. Clone the repository

```bash
git clone https://github.com/ahmedalfy140-jpg/store-app-clean-arch.git
cd store-app-clean-arch
```

### 2. Install dependencies

```bash
flutter pub get
```

### 3. Configure Firebase

Configure Firebase for your own application using the FlutterFire CLI or the Firebase setup instructions for Flutter.

Make sure Firebase Authentication and Firebase Storage are enabled in your Firebase project. Add the platform-specific Firebase configuration files locally; do not commit private credentials or configuration secrets.

### 4. Run the application

```bash
flutter run
```

## Project Structure

The source code is organized by features and Clean Architecture layers. Explore the `lib/` directory for the current implementation.

## Author

**Ahmed Esmat Abdelstar Elalfy**

- GitHub: [ahmedalfy140-jpg](https://github.com/ahmedalfy140-jpg)
- Repository: [store-app-clean-arch](https://github.com/ahmedalfy140-jpg/store-app-clean-arch)
