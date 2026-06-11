# 🚀 Quick Start Guide - Tours & Travels App

## 📋 Prerequisites
- Flutter SDK 3.0.0 or higher installed
- Your favorite IDE (VS Code or Android Studio)
- Android Emulator or iOS Simulator

## ⚡ Quick Setup (3 steps)

### Step 1: Navigate to Project
```bash
cd tours_travels_app
```

### Step 2: Get Dependencies
```bash
flutter pub get
```

### Step 3: Run the App
```bash
flutter run
```

That's it! The app should now be running on your device/emulator.

## 📱 Test the App

### Login Credentials
- Use any email (e.g., test@example.com)
- Use any password (minimum 6 characters)
- The app uses dummy data, no real authentication

### Navigation Flow
1. **Login/Signup** → Create account or sign in
2. **Home** → Browse featured and popular destinations
3. **Tap a destination** → View details
4. **Customize** → Select days and stay type
5. **Book Now** → See confirmation
6. **Explore** → Use filters to find destinations
7. **Profile** → View saved trips and destinations
8. **Settings** → Manage preferences

## 🎨 Key Features to Test

### Home Screen
- ✅ Horizontal scrolling featured destinations
- ✅ Grid of popular destinations
- ✅ Search bar (tap to search)
- ✅ Bottom navigation

### Destination Details
- ✅ Hero image animation
- ✅ Rating and stats
- ✅ Highlights badges
- ✅ Stay options
- ✅ Customize button

### Package Customization
- ✅ Day selector (slider + buttons)
- ✅ Stay type selection (Budget to Premium)
- ✅ Live price calculation
- ✅ Price summary
- ✅ Book confirmation dialog

### Explore Screen
- ✅ Search functionality
- ✅ Filter button (tap tune icon)
- ✅ Price range filter
- ✅ Duration filter
- ✅ Rating slider
- ✅ Active filter chips

### Profile Screen
- ✅ User stats (saved, trips, visited)
- ✅ Booked packages list
- ✅ Saved destinations carousel

### Settings Screen
- ✅ Dark mode toggle (UI only)
- ✅ Language selection
- ✅ Currency selection
- ✅ Notification settings
- ✅ Logout functionality

## 🔍 Troubleshooting

### Issue: "flutter: command not found"
**Solution**: Install Flutter SDK from https://flutter.dev

### Issue: Dependencies error
**Solution**:
```bash
flutter clean
flutter pub get
```

### Issue: No devices found
**Solution**: Start an emulator or connect a physical device
```bash
flutter emulators --launch <emulator_id>
```

### Issue: Build errors
**Solution**:
```bash
flutter clean
flutter pub get
flutter run
```

## 📱 Running on Different Platforms

### Android Emulator
```bash
flutter run -d android
```

### iOS Simulator (Mac only)
```bash
flutter run -d ios
```

### Chrome (Web)
```bash
flutter run -d chrome
```

### Physical Device
1. Enable USB debugging on your device
2. Connect via USB
3. Run: `flutter run`

## 🎯 What to Explore

### Glassmorphism Design
- Notice the blur effects on containers
- Transparent backgrounds with borders
- Gradient buttons and cards

### Smooth Animations
- Page transitions between screens
- Bottom navigation selection animation
- Loading states on buttons
- Modal dialogs and bottom sheets

### Responsive Design
- Try rotating the device
- Notice how layouts adapt
- Test on different screen sizes

### Interactive Elements
- Sliders for days and rating
- Switches and checkboxes
- Search and filter functionality
- Tap interactions with feedback

## 📝 Sample Test Flow

1. **Launch app** → See Login screen
2. **Tap "Sign Up"** → Fill signup form
3. **Submit** → See loading, then Home
4. **Browse destinations** → Scroll featured list
5. **Tap "Santorini"** → See details
6. **Tap "Customize"** → Package screen
7. **Select 7 days** → Move slider
8. **Choose "Luxury"** → See price update
9. **Tap "Book Now"** → See confirmation
10. **Tap "Done"** → Return to Home
11. **Tap "Explore"** → See all destinations
12. **Tap filter icon** → Open filters
13. **Select "Luxury" price** → Apply
14. **See filtered results** → Grid updates
15. **Tap "Profile"** → View your trips
16. **Tap "Settings"** → Manage preferences

## 🎨 Customization Tips

### Change Theme Colors
Edit: `lib/theme/app_theme.dart`
```dart
static const Color primaryColor = Color(0xFFYOURCOLOR);
```

### Add More Destinations
Edit: `lib/models/destination_model.dart`
Add to `dummyDestinations` list

### Modify UI Elements
Edit widgets in: `lib/widgets/`
- `glass_container.dart` - Glassmorphism effects
- `custom_button.dart` - Button styles
- `destination_card.dart` - Card layouts

## ✅ Verification Checklist

After setup, verify:
- [ ] App launches without errors
- [ ] Can navigate through all screens
- [ ] Bottom navigation works
- [ ] Forms validate correctly
- [ ] Filters apply properly
- [ ] Price calculations work
- [ ] Images load correctly
- [ ] Glassmorphism effects visible
- [ ] Animations are smooth
- [ ] All buttons are clickable

## 💡 Pro Tips

1. **Hot Reload**: Press `r` in terminal during development for instant updates
2. **Hot Restart**: Press `R` for full app restart
3. **Flutter DevTools**: Access via browser for debugging
4. **Inspector**: Use Flutter Inspector to examine widget tree
5. **Performance**: Check performance overlay with `flutter run --profile`

## 📞 Need Help?

Check the main README.md for:
- Detailed project structure
- Architecture explanation
- Full feature list
- Design specifications
- Customization guide

## 🎉 Enjoy!

You're all set! Explore the app, test all features, and see modern Flutter development in action.

**Happy Testing! ✈️**
