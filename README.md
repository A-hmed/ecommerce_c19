# 🛍️ E-Commerce Mobile App (ecommerce_c19)

A feature-rich, scalable Flutter E-Commerce application built using **Feature-First Clean Architecture**, **BLoC / Cubit** state management, **Retrofit & Dio** networking, and **Injectable + GetIt** dependency injection.

---

## 📱 Key Features & Business Flow

### 1. 🔐 Authentication (`features/auth`)
- **Login & Registration**: User sign in and sign up with validation and error handling.
- **Session Persistence**: Secure authentication token management using `SharedPreferences`.
- **Auto-Login**: Automatically routes authenticated users to the main application.

### 2. 🏠 Home & Discovery (`features/commerce`)
- **Interactive Home Screen**: Banner/Ads carousel, Categories horizontally browsable, and Featured Products section.
- **Category Explorer**: Side-by-side categories and sub-categories navigation with dynamic banner updates.
- **Products Catalog**: Category/Subcategory-filtered product grid with search bar and responsive product cards.

### 3. 🔍 Product Details (`features/commerce/ui/screens/product_details_screen`)
- **Image Slider & Carousel**: Multi-image slider with animated active capsule/dot indicators and wishlist action.
- **Product Overview**: Title, ratings with review count, sold count badge, and pricing.
- **Interactive Selectors**: Size (e.g., 38–42) and Color variants with checkmark indicators.
- **Expandable Description**: Clean "Read More" / "Read Less" text handling for product descriptions.
- **Dynamic Pricing & Cart Actions**: Real-time total price calculation with direct `CartCubit` integration and `QtyControlWidget`.

### 4. 🛒 Shopping Cart (`features/cart`)
- **Cart Management**: Real-time cart state synchronization with backend API.
- **Quantity Adjustments**: Increment and decrement item quantities with live updates and loading state guards.
- **Item Removal**: One-tap item deletion from cart.
- **Summary & Checkout**: Subtotal and total price calculation with a checkout flow.
- **Global Cart Badge**: Cart icon badge across app headers reflecting current cart count.

---

## 🏛️ Architecture & Project Structure

The project strictly follows the **Feature-First Clean Architecture** design pattern:

```text
lib/
├── core/
│   ├── di/                      # Dependency Injection (GetIt & Injectable)
│   ├── routes/                  # Centralized Route Management (AppRouter)
│   ├── shared_pref_utils/       # Local Token & Preference Storage
│   └── theme/                   # App Colors & Theme Configuration
│
├── features/
│   ├── auth/                    # Authentication feature (Data, Domain, Presentation)
│   ├── cart/                    # Shopping Cart feature (Data, Domain, Presentation)
│   ├── commerce/                # Home, Categories, Products & Product Details
│   ├── common/                  # Reusable UI widgets (AppButton, AppTextField, QtyControlWidget)
│   │   └── utils/               # Resource<T> wrapper (initial, loading, success, error)
│   └── network/                 # Retrofit ApiServices, ApiResult, and DTOs
│
└── main.dart                    # App entry point & DI initialization
```

### Layer Separation per Feature:
- **`data/`**: Remote data sources, Retrofit API endpoints, and Data Mappers (`EntityMapper` converting DTOs to Domain Entities).
- **`domain/`**: Pure Dart Entities, Abstract Repository interfaces, and single-responsibility UseCases.
- **`ui/`**: Presentation layer featuring Screens, Widgets, and Cubits managing UI state via `Resource<T>`.

---

## 🛠️ Tech Stack & Dependencies

| Category | Technology / Package |
| :--- | :--- |
| **Framework** | [Flutter](https://flutter.dev) & [Dart](https://dart.dev) |
| **State Management** | [flutter_bloc](https://pub.dev/packages/flutter_bloc) (Cubit) |
| **Dependency Injection** | [get_it](https://pub.dev/packages/get_it) & [injectable](https://pub.dev/packages/injectable) |
| **Networking** | [dio](https://pub.dev/packages/dio), [retrofit](https://pub.dev/packages/retrofit), [pretty_dio_logger](https://pub.dev/packages/pretty_dio_logger) |
| **Local Storage** | [shared_preferences](https://pub.dev/packages/shared_preferences) |
| **UI Components** | [fluttertoast](https://pub.dev/packages/fluttertoast), [shimmer](https://pub.dev/packages/shimmer), [cupertino_icons](https://pub.dev/packages/cupertino_icons) |
| **Code Generation** | [build_runner](https://pub.dev/packages/build_runner), `retrofit_generator`, `injectable_generator` |

---

## 🚀 Getting Started

### Prerequisites
- [Flutter SDK](https://docs.flutter.dev/get-started/install) (Dart SDK `^3.12.0` or compatible)
- Android Studio / Xcode / VS Code with Flutter extension

### Installation & Setup

1. **Clone the repository**:
   ```bash
   git clone https://github.com/your-username/ecommerce_c19.git
   cd ecommerce_c19
   ```

2. **Install dependencies**:
   ```bash
   flutter pub get
   ```

3. **Run Code Generation** (for Injectable DI & Retrofit API services):
   ```bash
   dart run build_runner build --delete-conflicting-outputs
   ```

4. **Run the App**:
   ```bash
   flutter run
   ```

---

## 🧪 Code Quality & Verification

Run static analysis to ensure code quality:
```bash
flutter analyze
```
