# Tours & Travels - Flutter Mobile App

A premium tours and travels mobile application with glassmorphism design and dark theme. This is a frontend-only application showcasing modern Flutter development practices.

## ✨ Features

### Screens Implemented
1. **Login Screen** - User authentication UI with social login options
2. **Signup Screen** - Registration form with validation
3. **Home Screen** - Featured destinations, search functionality, and bottom navigation
4. **Destination Details Screen** - Complete information about destinations
5. **Package Customization Screen** - Interactive package builder with day selector and stay options
6. **Explore Screen** - Grid view with advanced filtering (price, duration, rating)
7. **Profile Screen** - User profile with trip history and saved destinations
8. **Settings Screen** - App preferences and account management

### Design Features
- **Glassmorphism UI** - Blur effects, transparency, and soft shadows
- **Dark Theme** - Modern professional dark color scheme
- **Smooth Animations** - Page transitions and interactive elements
- **Bottom Navigation** - Intuitive navigation pattern
- **Responsive Design** - Adapts to different screen sizes
- **Reusable Components** - Clean, modular widget architecture

### Core Functionality (UI Only)
- Browse featured and popular destinations
- Search and filter destinations
- View detailed destination information
- Customize travel packages (days, budget, stay type)
- Price calculation based on selections
- User profile with saved trips
- Settings and preferences

## 📁 Project Structure

```
lib/
├── main.dart                          # App entry point
├── models/
│   ├── destination_model.dart         # Destination data model with dummy data
│   └── user_model.dart                # User and package models
├── screens/
│   ├── auth/
│   │   ├── login_screen.dart          # Login UI
│   │   └── signup_screen.dart         # Signup UI
│   ├── home/
│   │   └── home_screen.dart           # Home with bottom navigation
│   ├── destination/
│   │   ├── destination_details_screen.dart      # Destination info
│   │   └── package_customization_screen.dart    # Package builder
│   ├── explore/
│   │   └── explore_screen.dart        # Explore with filters
│   ├── profile/
│   │   └── profile_screen.dart        # User profile
│   └── settings/
│       └── settings_screen.dart       # App settings
├── widgets/
│   ├── glass_container.dart           # Glassmorphism container widget
│   ├── destination_card.dart          # Destination card components
│   ├── custom_button.dart             # Custom button widgets
│   └── custom_text_field.dart         # Custom input fields
├── theme/
│   └── app_theme.dart                 # Dark theme configuration
└── utils/
    └── constants.dart                 # App-wide constants
```

## 🚀 Getting Started

### Prerequisites
- Flutter SDK (3.0.0 or higher)
- Dart SDK (3.0.0 or higher)
- Android Studio / VS Code with Flutter extensions
- iOS Simulator (for Mac) or Android Emulator

### Installation Steps

1. **Clone or extract the project**
   ```bash
   cd tours_travels_app
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   flutter run
   ```

### Platform-Specific Setup

#### For Android:
```bash
flutter run -d android
```

#### For iOS (Mac only):
```bash
flutter run -d ios
```

#### For Web:
```bash
flutter run -d chrome
```

## 🎨 Design Specifications

### Color Palette
- **Primary**: `#6C63FF` (Purple)
- **Secondary**: `#FF6584` (Pink)
- **Accent**: `#00D9FF` (Cyan)
- **Background**: `#0A0E27` (Dark Blue)
- **Surface**: `#1A1F3A` (Dark Blue-Gray)

### Typography
- Display: 32-24px, Bold
- Headlines: 20-18px, Semi-bold
- Body: 16-14px, Regular
- Captions: 12px, Regular

### Spacing
- Small: 8px
- Medium: 16px
- Large: 24px
- XLarge: 32px

## 🏗️ Architecture

### Clean Architecture Principles
- **Models Layer**: Data models and dummy data
- **UI Layer**: Screens and widgets
- **Theme Layer**: Styling and theming
- **Utils Layer**: Constants and helpers

### Key Components

#### GlassContainer
Reusable glassmorphism container with blur effect:
```dart
GlassContainer(
  padding: EdgeInsets.all(16),
  borderRadius: 16,
  child: YourWidget(),
)
```

#### Custom Buttons
Gradient buttons with loading states:
```dart
CustomButton(
  text: 'Book Now',
  onPressed: () {},
  isLoading: false,
)
```

#### Destination Cards
Featured and compact variants for different layouts:
```dart
DestinationCard(
  destination: destination,
  isFeatured: true,
  onTap: () {},
)
```

## 📱 Screens Overview

### 1. Login Screen
- Email/password authentication UI
- Social login buttons (Google, Facebook)
- Form validation
- Link to signup screen

### 2. Signup Screen
- Full name, email, password fields
- Password confirmation
- Terms & conditions checkbox
- Form validation

### 3. Home Screen
- App bar with notifications
- Search bar with filter option
- Featured destinations (horizontal scroll)
- Popular destinations (grid)
- Bottom navigation bar

### 4. Destination Details Screen
- Hero image with app bar
- Rating, reviews, and duration stats
- Destination description
- Highlights badges
- Stay options list
- Best time to visit
- Price and customize button

### 5. Package Customization Screen
- Destination preview card
- Days selector (slider + buttons)
- Stay type options (Budget, Standard, Luxury, Premium)
- Real-time price calculation
- Price summary breakdown
- Book now button with confirmation dialog

### 6. Explore Screen
- Search functionality
- Filter by price range, duration, rating
- Active filter chips
- Grid view of destinations
- Empty state handling

### 7. Profile Screen
- User avatar with edit button
- Stats (saved, trips, visited)
- Booked packages list
- Saved destinations carousel

### 8. Settings Screen
- Appearance (dark mode, language, currency)
- Notifications settings
- Account management options
- Support and help center
- Logout functionality

## 🎯 Features Implemented

### UI/UX Features
✅ Glassmorphism design throughout
✅ Dark theme with gradients
✅ Smooth page transitions
✅ Interactive animations
✅ Form validation
✅ Loading states
✅ Empty states
✅ Modal dialogs
✅ Bottom sheets
✅ Snackbar notifications

### Navigation
✅ Bottom navigation bar
✅ Screen transitions
✅ Deep navigation (details → customization)
✅ Back navigation
✅ Navigation state management

### Interactive Elements
✅ Search functionality
✅ Filters (price, duration, rating)
✅ Sliders and selectors
✅ Switches and checkboxes
✅ Expandable sections
✅ Buttons with states

## 🔧 Customization

### Adding New Destinations
Edit `lib/models/destination_model.dart`:
```dart
Destination(
  id: '9',
  name: 'Your Destination',
  country: 'Country',
  description: 'Description...',
  imageUrl: 'https://...',
  rating: 4.8,
  reviews: 1234,
  basePrice: 300.0,
  minDays: 5,
  maxDays: 12,
  stayOptions: ['Budget', 'Standard', 'Luxury'],
  highlights: ['Highlight 1', 'Highlight 2'],
  bestTimeToVisit: 'Season',
  isFeatured: false,
),
```

### Modifying Theme Colors
Edit `lib/theme/app_theme.dart`:
```dart
static const Color primaryColor = Color(0xFF6C63FF);
static const Color secondaryColor = Color(0xFFFF6584);
// Modify other colors as needed
```

### Adding New Widgets
Create in `lib/widgets/` directory following the existing pattern:
```dart
class YourCustomWidget extends StatelessWidget {
  // Implementation
}
```

## 📝 Notes

### Frontend Only
- No backend integration
- No API calls
- No database
- Uses dummy/mock data
- All functionality is UI-based

### Data Persistence
- No local storage
- Data resets on app restart
- State management within screens only

### Images
- Uses placeholder image URLs
- Replace with actual images in production
- Error handling for failed image loads

## 🐛 Troubleshooting

### Common Issues

**Issue**: Package not found
```bash
flutter pub get
flutter clean
flutter pub get
```

**Issue**: Build errors
```bash
flutter clean
flutter pub get
flutter run
```

**Issue**: Images not loading
- Check internet connection
- Images are loaded from external URLs
- Network errors are handled gracefully

## 📦 Dependencies

- `flutter`: SDK
- `cupertino_icons`: iOS-style icons

All dependencies are minimal to keep the project lightweight.

## 🚀 Future Enhancements

Potential features for backend integration:
- Real authentication
- API integration
- Payment gateway
- Booking system
- User preferences storage
- Push notifications
- Social sharing
- Reviews and ratings
- Real-time availability
- Map integration

## 📄 License

This is a sample project for demonstration purposes.

## 👨‍💻 Development

Built with:
- Flutter 3.0+
- Dart 3.0+
- Material Design 3
- Clean Architecture principles

## 📞 Support

For issues or questions about running the app:
1. Ensure Flutter SDK is properly installed
2. Check that all dependencies are installed
3. Verify your development environment setup
4. Try `flutter doctor` to diagnose issues

---

**Enjoy exploring the Tours & Travels app! ✈️🌍**
