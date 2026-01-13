# 🛍️ OZi Clone - Kids E-Commerce App

![Flutter](https://img.shields.io/badge/Flutter-3.0+-02569B?logo=flutter)
![Dart](https://img.shields.io/badge/Dart-3.0+-0175C2?logo=dart)
![Provider](https://img.shields.io/badge/Provider-6.1.1-green)
![License](https://img.shields.io/badge/License-MIT-blue)

A kids' e-commerce mobile application built with **Flutter** and **Provider** state management. Features real-time cart synchronization, wishlist functionality, and a beautiful Material Design UI.

---

## 📱 Screenshots

| Home Screen | Categories | Cart | Wishlist |
|-------------|------------|------|----------|
| ![Home](screenshots/home.png) | ![Categories](screenshots/categories.png) | ![Cart](screenshots/cart.png) | ![Wishlist](screenshots/wishlist.png) |


---

## ✨ Features

### 🏪 Shopping Experience
- Browse 25+ products across 4 categories (Fashion, Toys, Pharmacy, Food)
- Category-based filtering on home screen
- Product grid with 2-column layout
- Beautiful product cards with images

### 🛒 Cart Management
- Add/remove items with quantity controls
- Real-time cart synchronization across all screens
- Floating cart button with item count
- Total amount calculation with savings display
- Delivery address selection

### ❤️ Wishlist
- Save favorite products
- Toggle wishlist from any screen
- Dedicated wishlist view
- Add to cart directly from wishlist

### 📍 Address Management
- Mandatory location selection on first launch
- Multiple delivery addresses
- Change address from dropdown
- Address persists across app

### 🎨 UI/UX
- Material Design principles
- Custom notification system with animations
- Bottom navigation with 4 tabs
- Smooth transitions and interactions
- OZi brand color scheme

---

## 🛠 Tech Stack

| Technology | Purpose |
|------------|---------|
| **Flutter 3.x** | UI Framework |
| **Dart 3.x** | Programming Language |
| **Provider 6.1.1** | State Management |
| **Material Design** | UI Components |
| **Unsplash API** | Product Images |

---

## 🏗 Architecture

Clean Architecture pattern with three layers:

```
┌─────────────────────────────────────┐
│      Presentation Layer             │
│  (Screens, Widgets, UI)             │
├─────────────────────────────────────┤
│      Business Logic Layer           │
│  (Providers - State Management)     │
├─────────────────────────────────────┤
│         Data Layer                  │
│  (Models, Data Sources)             │
└─────────────────────────────────────┘
```

### Project Structure
```
lib/
├── main.dart                          # App entry point
├── models/                            # Data models
│   ├── product.dart                   # Product model
│   └── cart_item.dart                 # Cart item model
├── providers/                         # State management
│   ├── cart_provider.dart             # Shopping cart logic
│   ├── wishlist_provider.dart         # Wishlist logic
│   └── address_provider.dart          # Address management
├── screens/                           # Full-page screens
│   ├── location_selection_screen.dart # Initial setup
│   ├── main_screen.dart               # Bottom navigation
│   ├── home_screen.dart               # Product browsing
│   ├── categories_screen.dart         # Category view
│   ├── wishlist_screen.dart           # Saved products
│   ├── profile_screen.dart            # User profile
│   └── cart_screen.dart               # Shopping cart
├── widgets/                           # Reusable components
│   └── custom_notification.dart       # Toast notifications
└── data/                              # Static data
    └── products.dart                  # Sample products
```

---

## 🚀 Getting Started

### Prerequisites
- Flutter SDK (3.0 or higher)
- Dart SDK (3.0 or higher)
- Android Studio / VS Code
- iOS Simulator / Android Emulator

### Installation

1. **Clone the repository**
```bash
git clone https://github.com/alextoppo0656/ozi_kids_store.git
cd ozi_kids_store
```

2. **Install dependencies**
```bash
flutter pub get
```

3. **Run the app**
```bash
# Check connected devices
flutter devices

# Run on specific device
flutter run -d <device_id>

# Or simply
flutter run
```

4. **Build for production**
```bash
# Android APK
flutter build apk --release

# iOS
flutter build ios --release
```

---

## 📦 Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  provider: ^6.1.1        # State management
  cupertino_icons: ^1.0.2 # iOS icons
```

---

## 🎯 Key Implementation Details

### 1. State Management with Provider

**CartProvider** - Manages shopping cart
```dart
class CartProvider extends ChangeNotifier {
  Map<String, CartItem> _items = {};
  
  void addItem(Product product) {
    if (_items.containsKey(product.id)) {
      _items[product.id]!.quantity++;
    } else {
      _items[product.id] = CartItem(product: product, quantity: 1);
    }
    notifyListeners();  // Trigger UI update
  }
}
```

**Key Features:**
- Single source of truth for cart state
- Automatic UI updates via `notifyListeners()`
- O(1) product lookup using Map

### 2. Cross-Screen State Synchronization

**Problem:** Cart quantity should persist across screens

**Solution:** Use `Consumer` to listen to provider changes
```dart
Consumer2<CartProvider, WishlistProvider>(
  builder: (context, cart, wishlist, child) {
    final quantity = cart.items[product.id]?.quantity ?? 0;
    return Text('$quantity');  // Always shows correct value
  },
)
```

### 3. Custom Notification System

Instead of SnackBar, built custom notifications using `Overlay`:
- Appears at top of screen
- Green border for success, red for errors
- Slide-down animation
- Auto-dismisses after 2 seconds

---

## 🚀 Key Improvements Over Original OZi App

### 1. **Fixed Location Dropdown Dismiss Behavior**

**Problem in Original App:**
- Location dropdown on home when clicked and opened
- Could NOT be dismissed by tapping outside or swiping down
- Could NOT be closed with back button
- User was forced to click a location every time to close it
- Very frustrating UX that interrupted browsing

**My Solution:**
```dart
// Used showModalBottomSheet with proper dismiss handling
showModalBottomSheet(
  context: context,
  isDismissible: true,        // ✅ Can dismiss by tapping outside
  enableDrag: true,            // ✅ Can dismiss by sliding down
  shape: RoundedRectangleBorder(
    borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
  ),
  builder: (context) {
    return AddressSelectionModal();
  },
);

// Bottom sheet closes on:
// 1. Tapping outside the modal
// 2. Sliding down
// 3. Pressing back button
// 4. Selecting an address (intentional close)
```

**Benefits:**
- ✅ Natural dismissal behavior matching Material Design guidelines
- ✅ User can close modal without selecting if they just want to browse
- ✅ Better UX - not forcing action unnecessarily
- ✅ Standard Android/iOS back button behavior restored

---

### 2. **Added "Clear All" Button in Cart**

**Problem in Original App:**
- No way to clear entire cart at once
- Had to remove items one by one using individual remove buttons
- Time-consuming if user had many items
- No bulk actions available

**My Solution:**
```dart
// In cart_screen.dart - Added header with Clear All button
Row(
  mainAxisAlignment: MainAxisAlignment.spaceBetween,
  children: [
    Text(
      'Cart Items (${cart.itemCount})',
      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
    ),
    TextButton.icon(
      onPressed: () {
        // Show confirmation dialog
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: Text('Clear Cart?'),
            content: Text('Remove all ${cart.itemCount} items from cart?'),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text('Cancel'),
              ),
              TextButton(
                onPressed: () {
                  cart.clearCart();
                  Navigator.pop(context);
                  CustomNotification.show(
                    context,
                    'Cart cleared successfully',
                    isSuccess: true,
                  );
                },
                style: TextButton.styleFrom(foregroundColor: Colors.red),
                child: Text('Clear All'),
              ),
            ],
          ),
        );
      },
      icon: Icon(Icons.delete_outline, color: Colors.red),
      label: Text('Clear All', style: TextStyle(color: Colors.red)),
    ),
  ],
)

// CartProvider method
void clearCart() {
  _items.clear();
  notifyListeners();
}
```

**Benefits:**
- ✅ Quick way to empty cart (useful for starting fresh)
- ✅ Confirmation dialog prevents accidental deletion
- ✅ Shows item count in confirmation ("Remove all 5 items?")
- ✅ Success notification after clearing
- ✅ Professional UX pattern (Gmail, Amazon use similar)

---

## 💡 Why These Improvements Matter

### Location Dropdown Fix:
- **User Frustration** → Original behavior violated Android/iOS conventions
- **Better Flow** → Users can browse without forced interruptions
- **Professional Feel** → Follows Material Design best practices

### Clear All Button:
- **Efficiency** → Delete 10 items in 2 clicks vs 10 clicks
- **Standard Pattern** → Expected behavior in e-commerce apps
- **Safety** → Confirmation dialog prevents mistakes

---

## 🔧 Code Implementation

**Location Dropdown (home_screen.dart):**
```dart
void _showAddressBottomSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    isDismissible: true,      // Key fix!
    enableDrag: true,          // Key fix!
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (context) {
      return Container(
        padding: EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Drag handle indicator
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            SizedBox(height: 20),
            Text('Select Delivery Address', 
                 style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            // ... address options
          ],
        ),
      );
    },
  );
}
```

**Clear Cart (cart_screen.dart):**
```dart
// CartProvider
void clearCart() {
  _items.clear();
  notifyListeners();
}

// Cart Screen UI
TextButton.icon(
  onPressed: () => _showClearCartDialog(context),
  icon: Icon(Icons.delete_outline, color: Colors.red),
  label: Text('Clear All', style: TextStyle(color: Colors.red)),
)

void _showClearCartDialog(BuildContext context) {
  final cart = Provider.of<CartProvider>(context, listen: false);
  
  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      title: Text('Clear Cart?'),
      content: Text('Remove all ${cart.itemCount} items from cart?'),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text('Cancel'),
        ),
        TextButton(
          onPressed: () {
            cart.clearCart();
            Navigator.pop(context);
            CustomNotification.show(
              context,
              'Cart cleared successfully',
              isSuccess: true,
            );
          },
          style: TextButton.styleFrom(foregroundColor: Colors.red),
          child: Text('Clear All'),
        ),
      ],
    ),
  );
}
```
---

## 📖 What I Learned

Through building this project, I gained expertise in:

✅ **Provider Pattern** - Deep understanding of ChangeNotifier, Consumer, and state propagation  
✅ **State Synchronization** - Maintaining consistent state across multiple screens  
✅ **Flutter Lifecycle** - Widget lifecycle methods and when to use StatefulWidget vs StatelessWidget  
✅ **Clean Architecture** - Separation of concerns with Models, Providers, and UI layers  
✅ **Material Design** - Implementing Google's design principles in Flutter  
✅ **Custom Widgets** - Building reusable components like custom notifications  
✅ **Performance** - Using ListView.builder, const constructors, and targeted rebuilds  

---

## 🎨 Design Decisions

### Why Provider?
- Officially recommended by Flutter team
- Simple learning curve
- Perfect for app of this complexity
- Efficient rebuilds (only listening widgets update)

### Why Not Redux/Bloc?
- Overkill for this app size
- Provider is more readable for this use case

### Why Clean Architecture?
- Makes code maintainable and testable
- Easy to swap data sources (mock → API)
- Clear separation of concerns
- Scales well as app grows

---

## 📝 License

This project is licensed under the MIT License.

---

## 🙏 Acknowledgments

- Flutter Team for the amazing framework
- Provider package maintainers
- Unsplash for free product images
- Material Design guidelines
- Flutter community for support

---

## 📊 Project Stats

- **Total Lines of Code:** ~2,500
- **Total Files:** 14
- **Development Time:** 7 days
- **Flutter Version:** 3.16.0
- **Dart Version:** 3.2.0

---

<div align="center">

### ⭐ Star this repo if you find it helpful!

**Made with ❤️ using Flutter**

</div>