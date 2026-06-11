import 'package:flutter/material.dart';
import '../../models/destination_model.dart';
import '../../theme/app_theme.dart';
import '../../utils/constants.dart';
import '../../widgets/glass_container.dart';
import '../../widgets/destination_card.dart';
import '../../widgets/custom_text_field.dart';
import '../destination/destination_details_screen.dart';

/// Explore screen with grid of destinations and filters
class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  List<Destination> _filteredDestinations = dummyDestinations;
  String _selectedPriceRange = 'All';
  String _selectedDuration = 'All';
  double _minRating = 0;
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _applyFilters() {
    setState(() {
      _filteredDestinations = dummyDestinations.where((destination) {
        // Search filter
        final searchQuery = _searchController.text.toLowerCase();
        if (searchQuery.isNotEmpty) {
          if (!destination.name.toLowerCase().contains(searchQuery) &&
              !destination.country.toLowerCase().contains(searchQuery)) {
            return false;
          }
        }

        // Price filter
        if (_selectedPriceRange != 'All') {
          if (_selectedPriceRange == 'Budget' && destination.basePrice > 200) return false;
          if (_selectedPriceRange == 'Mid-Range' &&
              (destination.basePrice < 200 || destination.basePrice > 350)) return false;
          if (_selectedPriceRange == 'Luxury' && destination.basePrice < 350) return false;
        }

        // Duration filter
        if (_selectedDuration != 'All') {
          if (_selectedDuration == 'Short' && destination.minDays > 5) return false;
          if (_selectedDuration == 'Medium' &&
              (destination.minDays < 5 || destination.maxDays > 10)) return false;
          if (_selectedDuration == 'Long' && destination.maxDays < 10) return false;
        }

        // Rating filter
        if (destination.rating < _minRating) return false;

        return true;
      }).toList();
    });
  }

  void _showFilters() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => _FilterBottomSheet(
        selectedPriceRange: _selectedPriceRange,
        selectedDuration: _selectedDuration,
        minRating: _minRating,
        onApply: (priceRange, duration, rating) {
          setState(() {
            _selectedPriceRange = priceRange;
            _selectedDuration = duration;
            _minRating = rating;
          });
          _applyFilters();
          Navigator.pop(context);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            AppTheme.backgroundColor,
            AppTheme.surfaceColor.withOpacity(0.5),
            AppTheme.backgroundColor,
          ],
        ),
      ),
      child: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.all(AppConstants.paddingLarge),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Explore',
                    style: Theme.of(context).textTheme.displaySmall,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${_filteredDestinations.length} destinations found',
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                  const SizedBox(height: 16),
                  
                  // Search bar
                  SearchTextField(
                    controller: _searchController,
                    onChanged: (_) => _applyFilters(),
                    onFilterTap: _showFilters,
                  ),
                  
                  // Active filters
                  if (_selectedPriceRange != 'All' ||
                      _selectedDuration != 'All' ||
                      _minRating > 0) ...[
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        if (_selectedPriceRange != 'All')
                          _FilterChip(
                            label: _selectedPriceRange,
                            onRemove: () {
                              setState(() => _selectedPriceRange = 'All');
                              _applyFilters();
                            },
                          ),
                        if (_selectedDuration != 'All')
                          _FilterChip(
                            label: _selectedDuration,
                            onRemove: () {
                              setState(() => _selectedDuration = 'All');
                              _applyFilters();
                            },
                          ),
                        if (_minRating > 0)
                          _FilterChip(
                            label: 'Rating: ${_minRating.toStringAsFixed(1)}+',
                            onRemove: () {
                              setState(() => _minRating = 0);
                              _applyFilters();
                            },
                          ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
            
            // Grid of destinations
            Expanded(
              child: _filteredDestinations.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(
                            Icons.search_off,
                            size: 64,
                            color: AppTheme.textTertiary,
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'No destinations found',
                            style: Theme.of(context).textTheme.titleLarge,
                          ),
                          Text(
                            'Try adjusting your filters',
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                        ],
                      ),
                    )
                  : GridView.builder(
                      padding: const EdgeInsets.all(AppConstants.paddingLarge),
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        childAspectRatio: 0.75,
                        crossAxisSpacing: AppConstants.paddingMedium,
                        mainAxisSpacing: AppConstants.paddingMedium,
                      ),
                      itemCount: _filteredDestinations.length,
                      itemBuilder: (context, index) {
                        return CompactDestinationCard(
                          destination: _filteredDestinations[index],
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => DestinationDetailsScreen(
                                  destination: _filteredDestinations[index],
                                ),
                              ),
                            );
                          },
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final VoidCallback onRemove;

  const _FilterChip({
    required this.label,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return GlassContainer(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: Theme.of(context).textTheme.bodySmall,
          ),
          const SizedBox(width: 4),
          GestureDetector(
            onTap: onRemove,
            child: const Icon(
              Icons.close,
              size: 16,
              color: AppTheme.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}

class _FilterBottomSheet extends StatefulWidget {
  final String selectedPriceRange;
  final String selectedDuration;
  final double minRating;
  final Function(String, String, double) onApply;

  const _FilterBottomSheet({
    required this.selectedPriceRange,
    required this.selectedDuration,
    required this.minRating,
    required this.onApply,
  });

  @override
  State<_FilterBottomSheet> createState() => _FilterBottomSheetState();
}

class _FilterBottomSheetState extends State<_FilterBottomSheet> {
  late String _priceRange;
  late String _duration;
  late double _rating;

  @override
  void initState() {
    super.initState();
    _priceRange = widget.selectedPriceRange;
    _duration = widget.selectedDuration;
    _rating = widget.minRating;
  }

  @override
  Widget build(BuildContext context) {
    return GlassContainer(
      margin: const EdgeInsets.all(AppConstants.paddingMedium),
      padding: const EdgeInsets.all(AppConstants.paddingLarge),
      borderRadius: AppConstants.radiusLarge,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Filters',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              TextButton(
                onPressed: () {
                  setState(() {
                    _priceRange = 'All';
                    _duration = 'All';
                    _rating = 0;
                  });
                },
                child: const Text('Reset'),
              ),
            ],
          ),
          
          const SizedBox(height: 24),
          
          // Price range
          Text(
            'Price Range',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            children: ['All', 'Budget', 'Mid-Range', 'Luxury'].map((range) {
              final isSelected = _priceRange == range;
              return GestureDetector(
                onTap: () => setState(() => _priceRange = range),
                child: GlassContainer(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  color: isSelected ? AppTheme.primaryColor.withOpacity(0.2) : null,
                  border: Border.all(
                    color: isSelected ? AppTheme.primaryColor : AppTheme.glassBorderColor,
                    width: isSelected ? 2 : 1.5,
                  ),
                  child: Text(
                    range,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: isSelected ? AppTheme.primaryColor : null,
                          fontWeight: isSelected ? FontWeight.w600 : null,
                        ),
                  ),
                ),
              );
            }).toList(),
          ),
          
          const SizedBox(height: 24),
          
          // Duration
          Text(
            'Duration',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            children: ['All', 'Short', 'Medium', 'Long'].map((dur) {
              final isSelected = _duration == dur;
              return GestureDetector(
                onTap: () => setState(() => _duration = dur),
                child: GlassContainer(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  color: isSelected ? AppTheme.primaryColor.withOpacity(0.2) : null,
                  border: Border.all(
                    color: isSelected ? AppTheme.primaryColor : AppTheme.glassBorderColor,
                    width: isSelected ? 2 : 1.5,
                  ),
                  child: Text(
                    dur,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: isSelected ? AppTheme.primaryColor : null,
                          fontWeight: isSelected ? FontWeight.w600 : null,
                        ),
                  ),
                ),
              );
            }).toList(),
          ),
          
          const SizedBox(height: 24),
          
          // Rating
          Text(
            'Minimum Rating',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: Slider(
                  value: _rating,
                  min: 0,
                  max: 5,
                  divisions: 10,
                  activeColor: AppTheme.primaryColor,
                  inactiveColor: AppTheme.textTertiary,
                  label: _rating == 0 ? 'Any' : _rating.toStringAsFixed(1),
                  onChanged: (value) => setState(() => _rating = value),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  gradient: AppTheme.primaryGradient,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.star, size: 16, color: Colors.white),
                    const SizedBox(width: 4),
                    Text(
                      _rating == 0 ? 'Any' : _rating.toStringAsFixed(1),
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          
          const SizedBox(height: 32),
          
          // Apply button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => widget.onApply(_priceRange, _duration, _rating),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                backgroundColor: AppTheme.primaryColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
                ),
              ),
              child: const Text(
                'Apply Filters',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
