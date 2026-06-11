import 'package:flutter/material.dart';
import '../../models/destination_model.dart';
import '../../theme/app_theme.dart';
import '../../utils/constants.dart';
import '../../widgets/glass_container.dart';
import '../../widgets/custom_button.dart';

/// Package customization screen for selecting days, budget, and stay type
class PackageCustomizationScreen extends StatefulWidget {
  final Destination destination;

  const PackageCustomizationScreen({
    super.key,
    required this.destination,
  });

  @override
  State<PackageCustomizationScreen> createState() => _PackageCustomizationScreenState();
}

class _PackageCustomizationScreenState extends State<PackageCustomizationScreen> {
  late int _selectedDays;
  late String _selectedStayOption;
  late double _totalPrice;

  @override
  void initState() {
    super.initState();
    _selectedDays = widget.destination.minDays;
    _selectedStayOption = widget.destination.stayOptions.first;
    _calculatePrice();
  }

  void _calculatePrice() {
    setState(() {
      _totalPrice = widget.destination.calculatePrice(_selectedDays, _selectedStayOption);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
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
              // App bar
              Padding(
                padding: const EdgeInsets.all(AppConstants.paddingLarge),
                child: Row(
                  children: [
                    GlassContainer(
                      width: 40,
                      height: 40,
                      borderRadius: 20,
                      onTap: () => Navigator.pop(context),
                      child: const Icon(Icons.arrow_back),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Text(
                        'Customize Package',
                        style: Theme.of(context).textTheme.headlineMedium,
                      ),
                    ),
                  ],
                ),
              ),
              
              // Content
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(AppConstants.paddingLarge),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Destination card
                      GlassCard(
                        child: Row(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: Image.network(
                                widget.destination.imageUrl,
                                width: 80,
                                height: 80,
                                fit: BoxFit.cover,
                                errorBuilder: (_, __, ___) => Container(
                                  width: 80,
                                  height: 80,
                                  color: AppTheme.cardColor,
                                ),
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    widget.destination.name,
                                    style: Theme.of(context).textTheme.titleLarge,
                                  ),
                                  const SizedBox(height: 4),
                                  Row(
                                    children: [
                                      const Icon(
                                        Icons.location_on,
                                        size: 16,
                                        color: AppTheme.accentColor,
                                      ),
                                      const SizedBox(width: 4),
                                      Text(
                                        widget.destination.country,
                                        style: Theme.of(context).textTheme.bodyMedium,
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      
                      const SizedBox(height: 32),
                      
                      // Number of days
                      Text(
                        'Number of Days',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 16),
                      GlassCard(
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  '$_selectedDays Days',
                                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                                        color: AppTheme.accentColor,
                                        fontWeight: FontWeight.bold,
                                      ),
                                ),
                                Row(
                                  children: [
                                    _CounterButton(
                                      icon: Icons.remove,
                                      onPressed: _selectedDays > widget.destination.minDays
                                          ? () {
                                              setState(() => _selectedDays--);
                                              _calculatePrice();
                                            }
                                          : null,
                                    ),
                                    const SizedBox(width: 16),
                                    _CounterButton(
                                      icon: Icons.add,
                                      onPressed: _selectedDays < widget.destination.maxDays
                                          ? () {
                                              setState(() => _selectedDays++);
                                              _calculatePrice();
                                            }
                                          : null,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            const SizedBox(height: 16),
                            Slider(
                              value: _selectedDays.toDouble(),
                              min: widget.destination.minDays.toDouble(),
                              max: widget.destination.maxDays.toDouble(),
                              divisions: widget.destination.maxDays - widget.destination.minDays,
                              activeColor: AppTheme.primaryColor,
                              inactiveColor: AppTheme.textTertiary,
                              onChanged: (value) {
                                setState(() => _selectedDays = value.toInt());
                                _calculatePrice();
                              },
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  '${widget.destination.minDays} days',
                                  style: Theme.of(context).textTheme.bodySmall,
                                ),
                                Text(
                                  '${widget.destination.maxDays} days',
                                  style: Theme.of(context).textTheme.bodySmall,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      
                      const SizedBox(height: 32),
                      
                      // Stay options
                      Text(
                        'Stay Options',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 16),
                      ...widget.destination.stayOptions.map((option) {
                        final isSelected = _selectedStayOption == option;
                        return GestureDetector(
                          onTap: () {
                            setState(() => _selectedStayOption = option);
                            _calculatePrice();
                          },
                          child: Container(
                            margin: const EdgeInsets.only(bottom: 12),
                            child: GlassContainer(
                              padding: const EdgeInsets.all(AppConstants.paddingMedium),
                              border: Border.all(
                                color: isSelected
                                    ? AppTheme.primaryColor
                                    : AppTheme.glassBorderColor,
                                width: isSelected ? 2 : 1.5,
                              ),
                              child: Row(
                                children: [
                                  Container(
                                    width: 50,
                                    height: 50,
                                    decoration: BoxDecoration(
                                      gradient: isSelected
                                          ? AppTheme.primaryGradient
                                          : null,
                                      color: isSelected ? null : AppTheme.cardColor,
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Icon(
                                      _getStayIcon(option),
                                      color: isSelected
                                          ? Colors.white
                                          : AppTheme.textSecondary,
                                    ),
                                  ),
                                  const SizedBox(width: 16),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          option,
                                          style: Theme.of(context)
                                              .textTheme
                                              .titleMedium
                                              ?.copyWith(
                                                fontWeight: FontWeight.bold,
                                              ),
                                        ),
                                        Text(
                                          _getStayDescription(option),
                                          style: Theme.of(context).textTheme.bodySmall,
                                        ),
                                      ],
                                    ),
                                  ),
                                  if (isSelected)
                                    const Icon(
                                      Icons.check_circle,
                                      color: AppTheme.primaryColor,
                                    ),
                                ],
                              ),
                            ),
                          ),
                        );
                      }),
                      
                      const SizedBox(height: 32),
                      
                      // Price summary
                      Text(
                        'Price Summary',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 16),
                      GlassCard(
                        child: Column(
                          children: [
                            _SummaryRow(
                              label: 'Base Price',
                              value: '\$${widget.destination.basePrice.toStringAsFixed(0)}/day',
                            ),
                            const Divider(color: AppTheme.glassBorderColor),
                            _SummaryRow(
                              label: 'Duration',
                              value: '$_selectedDays days',
                            ),
                            const Divider(color: AppTheme.glassBorderColor),
                            _SummaryRow(
                              label: 'Stay Type',
                              value: _selectedStayOption,
                            ),
                            const Divider(color: AppTheme.glassBorderColor),
                            const SizedBox(height: 8),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Total Price',
                                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                        fontWeight: FontWeight.bold,
                                      ),
                                ),
                                Text(
                                  '\$${_totalPrice.toStringAsFixed(2)}',
                                  style: Theme.of(context).textTheme.displaySmall?.copyWith(
                                        color: AppTheme.accentColor,
                                        fontWeight: FontWeight.bold,
                                      ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      
                      const SizedBox(height: 100),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      bottomSheet: GlassContainer(
        margin: const EdgeInsets.all(AppConstants.paddingMedium),
        padding: const EdgeInsets.all(AppConstants.paddingMedium),
        child: CustomButton(
          text: 'Book Now',
          onPressed: () {
            _showBookingConfirmation(context);
          },
        ),
      ),
    );
  }

  void _showBookingConfirmation(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        backgroundColor: Colors.transparent,
        child: GlassContainer(
          padding: const EdgeInsets.all(AppConstants.paddingLarge),
          borderRadius: AppConstants.radiusLarge,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 80,
                height: 80,
                decoration: const BoxDecoration(
                  gradient: AppTheme.primaryGradient,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.check,
                  size: 40,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 24),
              Text(
                'Booking Confirmed!',
                style: Theme.of(context).textTheme.headlineMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              Text(
                'Your trip to ${widget.destination.name} for $_selectedDays days has been booked successfully.',
                style: Theme.of(context).textTheme.bodyMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              CustomButton(
                text: 'Done',
                onPressed: () {
                  Navigator.of(context).pop();
                  Navigator.of(context).pop();
                  Navigator.of(context).pop();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  IconData _getStayIcon(String option) {
    switch (option) {
      case 'Budget':
        return Icons.hotel_outlined;
      case 'Standard':
        return Icons.hotel;
      case 'Luxury':
        return Icons.villa;
      case 'Premium':
        return Icons.castle;
      default:
        return Icons.hotel;
    }
  }

  String _getStayDescription(String option) {
    switch (option) {
      case 'Budget':
        return 'Comfortable hostels and budget hotels';
      case 'Standard':
        return '3-star hotels with essential amenities';
      case 'Luxury':
        return '4-5 star hotels with premium service';
      case 'Premium':
        return 'Exclusive resorts and boutique hotels';
      default:
        return '';
    }
  }
}

class _CounterButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onPressed;

  const _CounterButton({
    required this.icon,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return GlassContainer(
      width: 40,
      height: 40,
      borderRadius: 20,
      onTap: onPressed,
      color: onPressed != null ? AppTheme.primaryColor.withOpacity(0.2) : null,
      child: Icon(
        icon,
        size: 20,
        color: onPressed != null ? AppTheme.primaryColor : AppTheme.textTertiary,
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  final String label;
  final String value;

  const _SummaryRow({
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          Text(
            value,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
          ),
        ],
      ),
    );
  }
}
