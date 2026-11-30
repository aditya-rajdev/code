import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../app/router/route_names.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_dimensions.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../../../../core/widgets/neo_button.dart';
import '../../../../core/widgets/neo_card.dart';
import '../../../../shared/layout/app_layout.dart';
import '../../../../shared/providers/auth_provider.dart';
import '../../../../shared/providers/security_provider.dart';
import '../../../../shared/providers/theme_provider.dart';

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  int _selectedSection = 0; // 0: Profile, 1: Language, 2: Preferences, 3: Notifications, 4: Security
  String _preferredLanguage = 'Java';

  @override
  Widget build(BuildContext context) {
    final auth = ref.watch(authProvider);
    final user = auth.user;
    final themeMode = ref.watch(themeProvider);
    final security = ref.watch(securityProvider);
    final securityNotifier = ref.read(securityProvider.notifier);

    return AppLayout(
      title: 'Profile & Settings',
      currentRoute: RouteNames.settings,
      child: SingleChildScrollView(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 820),
            child: NeoCard(
              padding: const EdgeInsets.all(24),
              borderRadius: AppDimensions.radiusLarge,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Header Yellow Banner matching reference image: "Profile Settings"
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    decoration: BoxDecoration(
                      color: AppColors.yellow,
                      borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
                      border: Border.all(color: AppColors.border, width: 2),
                    ),
                    child: Text(
                      'Profile Settings',
                      style: AppTextStyles.h2.copyWith(fontSize: 20),
                    ),
                  ),
                const SizedBox(height: 20),

                // Settings Split: Left Sections List | Right Content Card matching reference image
                LayoutBuilder(
                  builder: (context, constraints) {
                    final isMobile = constraints.maxWidth < 620;

                    final leftList = isMobile
                        ? SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                              children: [
                                _buildSectionItem(0, Icons.person_rounded, 'Profile'),
                                const SizedBox(width: 8),
                                _buildSectionItem(1, Icons.translate_rounded, 'Language'),
                                const SizedBox(width: 8),
                                _buildSectionItem(2, Icons.tune_rounded, 'Preferences'),
                                const SizedBox(width: 8),
                                _buildSectionItem(3, Icons.notifications_none_rounded, 'Notifications'),
                                const SizedBox(width: 8),
                                _buildSectionItem(4, Icons.security_rounded, 'Security'),
                              ],
                            ),
                          )
                        : Column(
                            children: [
                              _buildSectionItem(0, Icons.person_rounded, 'Profile'),
                              const SizedBox(height: 8),
                              _buildSectionItem(1, Icons.translate_rounded, 'Language'),
                              const SizedBox(height: 8),
                              _buildSectionItem(2, Icons.tune_rounded, 'Preferences'),
                              const SizedBox(height: 8),
                              _buildSectionItem(3, Icons.notifications_none_rounded, 'Notifications'),
                              const SizedBox(height: 8),
                              _buildSectionItem(4, Icons.security_rounded, 'Security'),
                            ],
                          );

                    final rightContent = Container(
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFBFBF8),
                        borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
                        border: Border.all(color: AppColors.border, width: 2),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          // User Profile Summary Row matching reference image:
                          // Avatar 'A', @AdityaRaj, Rating 1247, Streak 14, Pencil Edit Icon
                          Row(
                            children: [
                              Container(
                                width: 50,
                                height: 50,
                                decoration: BoxDecoration(
                                  color: AppColors.purple,
                                  shape: BoxShape.circle,
                                  border: Border.all(color: AppColors.border, width: 2),
                                ),
                                child: Center(
                                  child: Text(
                                    user?.avatarLetter ?? 'A',
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 22,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      user?.username ?? 'AdityaRaj',
                                      style: AppTextStyles.h3.copyWith(fontSize: 16),
                                    ),
                                    Text(
                                      '@${user?.username ?? "AdityaRaj"}',
                                      style: AppTextStyles.bodySmall.copyWith(color: AppColors.textSecondary),
                                    ),
                                    const SizedBox(height: 4),
                                    Wrap(
                                      spacing: 8,
                                      runSpacing: 4,
                                      children: [
                                        Text('Rating: ${user?.rating ?? 1247}', style: AppTextStyles.button.copyWith(fontSize: 12)),
                                        Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            const Icon(Icons.local_fire_department_rounded, size: 16, color: AppColors.orange),
                                            const SizedBox(width: 2),
                                            Text('${user?.streak ?? 14}d', style: AppTextStyles.button.copyWith(fontSize: 12)),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              IconButton(
                                icon: const Icon(Icons.edit_outlined, size: 20),
                                onPressed: () {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(content: Text('Avatar customization demo mode')),
                                  );
                                },
                              ),
                            ],
                          ),
                          const SizedBox(height: 18),
                          const Divider(),
                          const SizedBox(height: 14),

                          // Preferred Language Dropdown matching reference image
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  'Preferred Language',
                                  style: AppTextStyles.h4.copyWith(fontSize: 13),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              const SizedBox(width: 8),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(AppDimensions.radiusSmall),
                                  border: Border.all(color: AppColors.border, width: 1.5),
                                ),
                                child: DropdownButtonHideUnderline(
                                  child: DropdownButton<String>(
                                    value: _preferredLanguage,
                                    items: ['Java', 'C++', 'Python', 'Go', 'Rust', 'Dart'].map((l) {
                                      return DropdownMenuItem(value: l, child: Text(l));
                                    }).toList(),
                                    onChanged: (val) {
                                      if (val != null) setState(() => _preferredLanguage = val);
                                    },
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),

                          // Toggles matching reference image:
                          // Enable Dark Mode, Disable Screenshot, Disable Copy, Hide Question
                          _buildSwitchTile(
                            label: 'Enable Dark Mode',
                            value: themeMode == ThemeMode.dark,
                            onChanged: (val) => ref.read(themeProvider.notifier).toggleTheme(),
                          ),
                          const SizedBox(height: 8),
                          _buildSwitchTile(
                            label: 'Disable Screenshot',
                            value: security.disableScreenshotWarning,
                            onChanged: (val) {
                              securityNotifier.updateSettings(disableScreenshotWarning: val);
                            },
                          ),
                          const SizedBox(height: 8),
                          _buildSwitchTile(
                            label: 'Disable Copy',
                            value: security.disableCopyWarning,
                            onChanged: (val) {
                              securityNotifier.updateSettings(disableCopyWarning: val);
                            },
                          ),
                          const SizedBox(height: 8),
                          _buildSwitchTile(
                            label: 'Hide Question',
                            value: security.hideQuestionOnBlur,
                            onChanged: (val) {
                              securityNotifier.updateSettings(hideQuestionOnBlur: val);
                            },
                          ),
                          const SizedBox(height: 24),

                          // Save Changes Button matching reference image: Teal NeoButton
                          NeoButton(
                            text: 'Save Changes',
                            variant: NeoButtonVariant.teal,
                            height: 44,
                            isFullWidth: true,
                            onPressed: () {
                              if (user != null) {
                                ref.read(authProvider.notifier).updateProfile(
                                      user.copyWith(preferredLanguage: _preferredLanguage),
                                    );
                              }
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Settings saved successfully!'),
                                  backgroundColor: AppColors.green,
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    );

                    if (isMobile) {
                      return Column(
                        children: [
                          leftList,
                          const SizedBox(height: 16),
                          rightContent,
                        ],
                      );
                    }

                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(flex: 35, child: leftList),
                        const SizedBox(width: 18),
                        Expanded(flex: 65, child: rightContent),
                      ],
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    ),
  );
  }

  Widget _buildSectionItem(int index, IconData icon, String label) {
    final isSelected = _selectedSection == index;
    return GestureDetector(
      onTap: () => setState(() => _selectedSection = index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.purple : const Color(0xFFF7F7F0),
          borderRadius: BorderRadius.circular(AppDimensions.radiusSmall),
          border: Border.all(color: AppColors.border, width: 1.5),
          boxShadow: isSelected
              ? const [
                  BoxShadow(color: AppColors.shadow, offset: Offset(2, 2), blurRadius: 0),
                ]
              : null,
        ),
        child: Row(
          children: [
            Icon(icon, size: 18, color: isSelected ? Colors.white : AppColors.textPrimary),
            const SizedBox(width: 10),
            Text(
              label,
              style: AppTextStyles.button.copyWith(
                fontSize: 13,
                color: isSelected ? Colors.white : AppColors.textPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSwitchTile({
    required String label,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Text(
            label,
            style: AppTextStyles.bodyMedium,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        const SizedBox(width: 8),
        Switch(
          value: value,
          onChanged: onChanged,
          activeThumbColor: AppColors.purple,
          activeTrackColor: AppColors.purple.withValues(alpha: 0.3),
        ),
      ],
    );
  }
}
