/// Model class for user data
class User {
  final String id;
  final String name;
  final String email;
  final String avatarUrl;
  final List<String> savedDestinations;
  final List<Package> bookedPackages;

  User({
    required this.id,
    required this.name,
    required this.email,
    required this.avatarUrl,
    this.savedDestinations = const [],
    this.bookedPackages = const [],
  });
}

/// Model class for travel packages
class Package {
  final String id;
  final String destinationId;
  final String destinationName;
  final int days;
  final String stayOption;
  final double totalPrice;
  final DateTime bookingDate;
  final String status; // 'upcoming', 'completed', 'cancelled'

  Package({
    required this.id,
    required this.destinationId,
    required this.destinationName,
    required this.days,
    required this.stayOption,
    required this.totalPrice,
    required this.bookingDate,
    this.status = 'upcoming',
  });
}

// Dummy current user
User currentUser = User(
  id: 'user_001',
  name: 'Alex Johnson',
  email: 'alex.johnson@email.com',
  avatarUrl: 'https://i.pravatar.cc/300?img=33',
  savedDestinations: ['1', '2', '3'],
  bookedPackages: [
    Package(
      id: 'pkg_001',
      destinationId: '1',
      destinationName: 'Santorini, Greece',
      days: 7,
      stayOption: 'Luxury',
      totalPrice: 2625.0,
      bookingDate: DateTime.now().subtract(const Duration(days: 15)),
      status: 'upcoming',
    ),
    Package(
      id: 'pkg_002',
      destinationId: '2',
      destinationName: 'Bali, Indonesia',
      days: 10,
      stayOption: 'Standard',
      totalPrice: 1800.0,
      bookingDate: DateTime.now().subtract(const Duration(days: 90)),
      status: 'completed',
    ),
  ],
);
