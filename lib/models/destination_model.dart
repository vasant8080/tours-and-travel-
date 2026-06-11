/// Model class for travel destinations
class Destination {
  final String id;
  final String name;
  final String country;
  final String description;
  final String imageUrl;
  final double rating;
  final int reviews;
  final double basePrice;
  final int minDays;
  final int maxDays;
  final List<String> stayOptions;
  final List<String> highlights;
  final String bestTimeToVisit;
  final bool isFeatured;

  Destination({
    required this.id,
    required this.name,
    required this.country,
    required this.description,
    required this.imageUrl,
    required this.rating,
    required this.reviews,
    required this.basePrice,
    required this.minDays,
    required this.maxDays,
    required this.stayOptions,
    required this.highlights,
    required this.bestTimeToVisit,
    this.isFeatured = false,
  });

  // Calculate price based on days and stay option
  double calculatePrice(int days, String stayOption) {
    double multiplier = 1.0;
    switch (stayOption) {
      case 'Budget':
        multiplier = 0.8;
        break;
      case 'Standard':
        multiplier = 1.0;
        break;
      case 'Luxury':
        multiplier = 1.5;
        break;
      case 'Premium':
        multiplier = 2.0;
        break;
    }
    return basePrice * days * multiplier;
  }
}

// Dummy data for destinations
List<Destination> dummyDestinations = [
  Destination(
    id: '1',
    name: 'Santorini',
    country: 'Greece',
    description: 'A stunning island paradise with white-washed buildings, blue-domed churches, and breathtaking sunsets over the Aegean Sea.',
    imageUrl: 'https://images.unsplash.com/photo-1613395877344-13d4a8e0d49e?w=800',
    rating: 4.9,
    reviews: 2847,
    basePrice: 250.0,
    minDays: 3,
    maxDays: 10,
    stayOptions: ['Budget', 'Standard', 'Luxury', 'Premium'],
    highlights: ['Sunset Views', 'Beach Clubs', 'Wine Tours', 'Ancient Ruins'],
    bestTimeToVisit: 'April to November',
    isFeatured: true,
  ),
  Destination(
    id: '2',
    name: 'Bali',
    country: 'Indonesia',
    description: 'Tropical paradise featuring lush rice terraces, ancient temples, pristine beaches, and vibrant culture.',
    imageUrl: 'https://images.unsplash.com/photo-1537996194471-e657df975ab4?w=800',
    rating: 4.8,
    reviews: 3921,
    basePrice: 180.0,
    minDays: 5,
    maxDays: 14,
    stayOptions: ['Budget', 'Standard', 'Luxury', 'Premium'],
    highlights: ['Temple Tours', 'Rice Terraces', 'Surfing', 'Spa & Wellness'],
    bestTimeToVisit: 'April to October',
    isFeatured: true,
  ),
  Destination(
    id: '3',
    name: 'Maldives',
    country: 'Maldives',
    description: 'Luxury island resort destination with crystal-clear waters, overwater bungalows, and world-class diving.',
    imageUrl: 'https://images.unsplash.com/photo-1514282401047-d79a71a590e8?w=800',
    rating: 4.9,
    reviews: 1876,
    basePrice: 400.0,
    minDays: 4,
    maxDays: 10,
    stayOptions: ['Standard', 'Luxury', 'Premium'],
    highlights: ['Overwater Villas', 'Scuba Diving', 'Private Beaches', 'Spa Resorts'],
    bestTimeToVisit: 'November to April',
    isFeatured: true,
  ),
  Destination(
    id: '4',
    name: 'Dubai',
    country: 'UAE',
    description: 'Modern metropolis blending traditional culture with futuristic architecture, luxury shopping, and desert adventures.',
    imageUrl: 'https://images.unsplash.com/photo-1512453979798-5ea266f8880c?w=800',
    rating: 4.7,
    reviews: 4532,
    basePrice: 300.0,
    minDays: 3,
    maxDays: 8,
    stayOptions: ['Budget', 'Standard', 'Luxury', 'Premium'],
    highlights: ['Burj Khalifa', 'Desert Safari', 'Shopping Malls', 'Palm Jumeirah'],
    bestTimeToVisit: 'November to March',
    isFeatured: false,
  ),
  Destination(
    id: '5',
    name: 'Paris',
    country: 'France',
    description: 'The City of Light, famous for its art, fashion, gastronomy, and iconic landmarks like the Eiffel Tower.',
    imageUrl: 'https://images.unsplash.com/photo-1502602898657-3e91760cbb34?w=800',
    rating: 4.8,
    reviews: 5621,
    basePrice: 280.0,
    minDays: 4,
    maxDays: 10,
    stayOptions: ['Budget', 'Standard', 'Luxury', 'Premium'],
    highlights: ['Eiffel Tower', 'Louvre Museum', 'Notre-Dame', 'Seine River Cruise'],
    bestTimeToVisit: 'April to October',
    isFeatured: false,
  ),
  Destination(
    id: '6',
    name: 'Tokyo',
    country: 'Japan',
    description: 'A fascinating blend of ancient traditions and cutting-edge technology, featuring temples, gardens, and neon-lit streets.',
    imageUrl: 'https://images.unsplash.com/photo-1540959733332-eab4deabeeaf?w=800',
    rating: 4.9,
    reviews: 3456,
    basePrice: 260.0,
    minDays: 5,
    maxDays: 12,
    stayOptions: ['Budget', 'Standard', 'Luxury', 'Premium'],
    highlights: ['Mount Fuji', 'Cherry Blossoms', 'Temples', 'Shopping Districts'],
    bestTimeToVisit: 'March to May, September to November',
    isFeatured: false,
  ),
  Destination(
    id: '7',
    name: 'New York',
    country: 'USA',
    description: 'The city that never sleeps, offering world-class museums, Broadway shows, and iconic landmarks.',
    imageUrl: 'https://images.unsplash.com/photo-1496442226666-8d4d0e62e6e9?w=800',
    rating: 4.7,
    reviews: 6789,
    basePrice: 320.0,
    minDays: 4,
    maxDays: 10,
    stayOptions: ['Budget', 'Standard', 'Luxury', 'Premium'],
    highlights: ['Statue of Liberty', 'Central Park', 'Broadway', 'Times Square'],
    bestTimeToVisit: 'April to June, September to November',
    isFeatured: false,
  ),
  Destination(
    id: '8',
    name: 'Iceland',
    country: 'Iceland',
    description: 'Land of fire and ice, featuring dramatic landscapes, geysers, hot springs, and the Northern Lights.',
    imageUrl: 'https://images.unsplash.com/photo-1504893524553-b855bce32c67?w=800',
    rating: 4.9,
    reviews: 2134,
    basePrice: 350.0,
    minDays: 5,
    maxDays: 12,
    stayOptions: ['Budget', 'Standard', 'Luxury', 'Premium'],
    highlights: ['Northern Lights', 'Blue Lagoon', 'Waterfalls', 'Glaciers'],
    bestTimeToVisit: 'June to August (Summer), September to March (Northern Lights)',
    isFeatured: false,
  ),
];
