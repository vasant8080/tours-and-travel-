import 'package:flutter/material.dart';

/// App-wide constants
class AppConstants {
  // App info
  static const String appName = 'Tours & Travels';
  static const String appVersion = '1.0.0';
  
  // Spacing
  static const double paddingSmall = 8.0;
  static const double paddingMedium = 16.0;
  static const double paddingLarge = 24.0;
  static const double paddingXLarge = 32.0;
  
  // Border radius
  static const double radiusSmall = 8.0;
  static const double radiusMedium = 16.0;
  static const double radiusLarge = 24.0;
  static const double radiusXLarge = 32.0;
  
  // Icon sizes
  static const double iconSmall = 16.0;
  static const double iconMedium = 24.0;
  static const double iconLarge = 32.0;
  
  // Animation durations
  static const Duration animationDuration = Duration(milliseconds: 300);
  static const Duration longAnimationDuration = Duration(milliseconds: 500);
  
  // Glass effect values
  static const double blurStrength = 10.0;
  static const double glassOpacity = 0.2;
  static const double glassBorderOpacity = 0.3;
  
  // Stay options
  static const List<String> stayOptions = [
    'Budget',
    'Standard',
    'Luxury',
    'Premium',
  ];
  
  // Filter price ranges
  static const Map<String, RangeValues> priceRanges = {
    'Budget': RangeValues(0, 1000),
    'Mid-Range': RangeValues(1000, 3000),
    'Luxury': RangeValues(3000, 10000),
  };
  
  // Default placeholder image
  static const String placeholderImage = 'https://via.placeholder.com/400x300';
}

/// Extension for adding spacing
extension SpacingExtension on num {
  SizedBox get verticalSpace => SizedBox(height: toDouble());
  SizedBox get horizontalSpace => SizedBox(width: toDouble());
}
