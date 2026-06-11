import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../utils/constants.dart';
import '../../widgets/glass_container.dart';
import '../auth/login_screen.dart';

/// Settings screen with app preferences
class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _darkMode = true;
  bool _notifications = true;
  String _language = 'English';
  String _currency = 'USD';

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
        child: CustomScrollView(
          slivers: [
            // Header
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(AppConstants.paddingLarge),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Settings',
                      style: Theme.of(context).textTheme.displaySmall,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Manage your preferences',
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                  ],
                ),
              ),
            ),
            
            // Appearance section
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppConstants.paddingLarge,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'APPEARANCE',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            letterSpacing: 1.2,
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                    const SizedBox(height: 12),
                    GlassCard(
                      padding: EdgeInsets.zero,
                      child: Column(
                        children: [
                          _SettingsTile(
                            icon: Icons.dark_mode,
                            title: 'Dark Mode',
                            subtitle: 'Enable dark theme',
                            trailing: Switch(
                              value: _darkMode,
                              onChanged: (value) {
                                setState(() => _darkMode = value);
                              },
                              activeColor: AppTheme.primaryColor,
                            ),
                          ),
                          const Divider(height: 1, color: AppTheme.glassBorderColor),
                          _SettingsTile(
                            icon: Icons.language,
                            title: 'Language',
                            subtitle: _language,
                            trailing: const Icon(
                              Icons.chevron_right,
                              color: AppTheme.textTertiary,
                            ),
                            onTap: () => _showLanguageDialog(),
                          ),
                          const Divider(height: 1, color: AppTheme.glassBorderColor),
                          _SettingsTile(
                            icon: Icons.attach_money,
                            title: 'Currency',
                            subtitle: _currency,
                            trailing: const Icon(
                              Icons.chevron_right,
                              color: AppTheme.textTertiary,
                            ),
                            onTap: () => _showCurrencyDialog(),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            
            const SliverToBoxAdapter(child: SizedBox(height: 24)),
            
            // Notifications section
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppConstants.paddingLarge,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'NOTIFICATIONS',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            letterSpacing: 1.2,
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                    const SizedBox(height: 12),
                    GlassCard(
                      padding: EdgeInsets.zero,
                      child: Column(
                        children: [
                          _SettingsTile(
                            icon: Icons.notifications,
                            title: 'Push Notifications',
                            subtitle: 'Receive travel updates',
                            trailing: Switch(
                              value: _notifications,
                              onChanged: (value) {
                                setState(() => _notifications = value);
                              },
                              activeColor: AppTheme.primaryColor,
                            ),
                          ),
                          const Divider(height: 1, color: AppTheme.glassBorderColor),
                          _SettingsTile(
                            icon: Icons.email,
                            title: 'Email Notifications',
                            subtitle: 'Get deals and offers',
                            trailing: const Icon(
                              Icons.chevron_right,
                              color: AppTheme.textTertiary,
                            ),
                            onTap: () {},
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            
            const SliverToBoxAdapter(child: SizedBox(height: 24)),
            
            // Account section
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppConstants.paddingLarge,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'ACCOUNT',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            letterSpacing: 1.2,
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                    const SizedBox(height: 12),
                    GlassCard(
                      padding: EdgeInsets.zero,
                      child: Column(
                        children: [
                          _SettingsTile(
                            icon: Icons.person,
                            title: 'Edit Profile',
                            subtitle: 'Update your information',
                            trailing: const Icon(
                              Icons.chevron_right,
                              color: AppTheme.textTertiary,
                            ),
                            onTap: () {},
                          ),
                          const Divider(height: 1, color: AppTheme.glassBorderColor),
                          _SettingsTile(
                            icon: Icons.security,
                            title: 'Privacy & Security',
                            subtitle: 'Manage your privacy',
                            trailing: const Icon(
                              Icons.chevron_right,
                              color: AppTheme.textTertiary,
                            ),
                            onTap: () {},
                          ),
                          const Divider(height: 1, color: AppTheme.glassBorderColor),
                          _SettingsTile(
                            icon: Icons.credit_card,
                            title: 'Payment Methods',
                            subtitle: 'Manage payment options',
                            trailing: const Icon(
                              Icons.chevron_right,
                              color: AppTheme.textTertiary,
                            ),
                            onTap: () {},
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            
            const SliverToBoxAdapter(child: SizedBox(height: 24)),
            
            // Support section
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppConstants.paddingLarge,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'SUPPORT',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            letterSpacing: 1.2,
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                    const SizedBox(height: 12),
                    GlassCard(
                      padding: EdgeInsets.zero,
                      child: Column(
                        children: [
                          _SettingsTile(
                            icon: Icons.help,
                            title: 'Help Center',
                            subtitle: 'Get support',
                            trailing: const Icon(
                              Icons.chevron_right,
                              color: AppTheme.textTertiary,
                            ),
                            onTap: () {},
                          ),
                          const Divider(height: 1, color: AppTheme.glassBorderColor),
                          _SettingsTile(
                            icon: Icons.info,
                            title: 'About',
                            subtitle: 'Version 1.0.0',
                            trailing: const Icon(
                              Icons.chevron_right,
                              color: AppTheme.textTertiary,
                            ),
                            onTap: () {},
                          ),
                          const Divider(height: 1, color: AppTheme.glassBorderColor),
                          _SettingsTile(
                            icon: Icons.description,
                            title: 'Terms & Conditions',
                            subtitle: 'Legal information',
                            trailing: const Icon(
                              Icons.chevron_right,
                              color: AppTheme.textTertiary,
                            ),
                            onTap: () {},
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            
            const SliverToBoxAdapter(child: SizedBox(height: 24)),
            
            // Logout button
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppConstants.paddingLarge,
                ),
                child: GlassCard(
                  onTap: () => _showLogoutDialog(),
                  child: Row(
                    children: [
                      Container(
                        width: 50,
                        height: 50,
                        decoration: BoxDecoration(
                          gradient: AppTheme.accentGradient,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(
                          Icons.logout,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Text(
                          'Logout',
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                color: AppTheme.secondaryColor,
                                fontWeight: FontWeight.w600,
                              ),
                        ),
                      ),
                      const Icon(
                        Icons.chevron_right,
                        color: AppTheme.textTertiary,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            
            const SliverToBoxAdapter(child: SizedBox(height: 100)),
          ],
        ),
      ),
    );
  }

  void _showLanguageDialog() {
    showDialog(
      context: context,
      builder: (context) => _OptionDialog(
        title: 'Select Language',
        options: const ['English', 'Spanish', 'French', 'German', 'Japanese'],
        selectedOption: _language,
        onSelect: (value) {
          setState(() => _language = value);
        },
      ),
    );
  }

  void _showCurrencyDialog() {
    showDialog(
      context: context,
      builder: (context) => _OptionDialog(
        title: 'Select Currency',
        options: const ['USD', 'EUR', 'GBP', 'JPY', 'AUD'],
        selectedOption: _currency,
        onSelect: (value) {
          setState(() => _currency = value);
        },
      ),
    );
  }

  void _showLogoutDialog() {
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
              const Icon(
                Icons.logout,
                size: 60,
                color: AppTheme.secondaryColor,
              ),
              const SizedBox(height: 16),
              Text(
                'Logout',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 8),
              Text(
                'Are you sure you want to logout?',
                style: Theme.of(context).textTheme.bodyMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: GlassContainer(
                      onTap: () => Navigator.pop(context),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      child: Center(
                        child: Text(
                          'Cancel',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: AppTheme.accentGradient,
                        borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
                      ),
                      child: Material(
                        color: Colors.transparent,
                        child: InkWell(
                          onTap: () {
                            Navigator.of(context).pushAndRemoveUntil(
                              MaterialPageRoute(builder: (_) => const LoginScreen()),
                              (route) => false,
                            );
                          },
                          borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            child: const Center(
                              child: Text(
                                'Logout',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SettingsTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Widget trailing;
  final VoidCallback? onTap;

  const _SettingsTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.trailing,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(AppConstants.paddingMedium),
        child: Row(
          children: [
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                gradient: AppTheme.primaryGradient,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: Colors.white),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  Text(
                    subtitle,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ),
            trailing,
          ],
        ),
      ),
    );
  }
}

class _OptionDialog extends StatelessWidget {
  final String title;
  final List<String> options;
  final String selectedOption;
  final Function(String) onSelect;

  const _OptionDialog({
    required this.title,
    required this.options,
    required this.selectedOption,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      child: GlassContainer(
        padding: const EdgeInsets.all(AppConstants.paddingLarge),
        borderRadius: AppConstants.radiusLarge,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              title,
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 16),
            ...options.map((option) {
              final isSelected = option == selectedOption;
              return GestureDetector(
                onTap: () {
                  onSelect(option);
                  Navigator.pop(context);
                },
                child: Container(
                  margin: const EdgeInsets.only(bottom: 8),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? AppTheme.primaryColor.withOpacity(0.2)
                        : AppTheme.cardColor.withOpacity(0.3),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: isSelected
                          ? AppTheme.primaryColor
                          : AppTheme.glassBorderColor,
                      width: isSelected ? 2 : 1,
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        option,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              fontWeight: isSelected ? FontWeight.w600 : null,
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
              );
            }),
          ],
        ),
      ),
    );
  }
}
