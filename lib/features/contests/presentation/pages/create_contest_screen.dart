import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../app/router/route_names.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_dimensions.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../../../../core/widgets/neo_button.dart';
import '../../../../core/widgets/neo_card.dart';
import '../../../../core/widgets/neo_text_field.dart';
import '../../../../shared/layout/app_layout.dart';
import '../../../../shared/models/contest_model.dart';
import '../../../../shared/providers/contest_provider.dart';

class CreateContestScreen extends ConsumerStatefulWidget {
  const CreateContestScreen({super.key});

  @override
  ConsumerState<CreateContestScreen> createState() => _CreateContestScreenState();
}

class _CreateContestScreenState extends ConsumerState<CreateContestScreen> {
  final _titleController = TextEditingController(text: 'Campus Coders Duel');
  int _selectedTypeIndex = 0; // 0: 1v1, 1: 2x2, 2: Group
  int _selectedVisibilityIndex = 1; // 0: College Only, 1: Public, 2: Invite
  int _selectedQuestionModeIndex = 0; // 0: Custom, 1: Random
  int _questionCount = 3;
  String _difficulty = 'Medium';
  int _durationMinutes = 60;

  final Set<String> _selectedLanguages = {'C++', 'Java', 'Python', 'Go', 'Rust'};

  @override
  void dispose() {
    _titleController.dispose();
    super.dispose();
  }

  void _handleCreateContest() {
    ContestType type;
    switch (_selectedTypeIndex) {
      case 0:
        type = ContestType.duel1v1;
        break;
      case 1:
        type = ContestType.squad2v2;
        break;
      default:
        type = ContestType.group;
    }

    final newContest = ContestModel(
      id: 'c_custom_${DateTime.now().millisecondsSinceEpoch}',
      title: _titleController.text.isNotEmpty ? _titleController.text : 'Custom Arena Contest',
      organizer: 'AdityaRaj (Host)',
      type: type,
      status: ContestStatus.live,
      startTime: DateTime.now(),
      durationMinutes: _durationMinutes,
      participantsCount: 1,
      questionsCount: _questionCount,
      difficulty: _difficulty,
      isRegistered: true,
      timeToStartFormatted: 'Starts Now',
      description: 'Host-created contest with language fairness and anti-cheat proctoring.',
      supportedLanguages: _selectedLanguages.toList(),
    );

    ref.read(contestListProvider.notifier).addContest(newContest);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Contest "${newContest.title}" created successfully!'),
        backgroundColor: AppColors.green,
      ),
    );

    if (_selectedTypeIndex == 0) {
      context.go(RouteNames.duel1v1);
    } else if (_selectedTypeIndex == 1) {
      context.go(RouteNames.squad2v2);
    } else {
      context.go(RouteNames.groupComp);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AppLayout(
      title: 'Create Contest',
      currentRoute: RouteNames.createContest,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back_rounded),
        onPressed: () => context.go(RouteNames.contests),
      ),
      child: Center(
        child: SingleChildScrollView(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 620),
            child: NeoCard(
              padding: const EdgeInsets.all(24),
              backgroundColor: AppColors.cardLight,
              borderRadius: AppDimensions.radiusLarge,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Header Yellow Banner matching reference image
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    decoration: BoxDecoration(
                      color: AppColors.yellow,
                      borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
                      border: Border.all(color: AppColors.border, width: 2),
                    ),
                    child: Text(
                      'Create Contest',
                      style: AppTextStyles.h2.copyWith(fontSize: 20),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Contest Name
                  NeoTextField(
                    controller: _titleController,
                    labelText: 'Contest Name',
                    hintText: 'e.g. Winter Code Blitz 2026',
                    prefixIcon: const Icon(Icons.title_rounded),
                  ),
                  const SizedBox(height: 18),

                  // Contest Type pills matching reference image (1v1, 2x2, Group)
                  Text('Contest Type', style: AppTextStyles.h4.copyWith(fontSize: 13)),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      _buildPillOption(
                        label: '1v1',
                        isSelected: _selectedTypeIndex == 0,
                        onTap: () => setState(() => _selectedTypeIndex = 0),
                        activeColor: AppColors.purple,
                        activeTextColor: Colors.white,
                      ),
                      const SizedBox(width: 10),
                      _buildPillOption(
                        label: '2x2',
                        isSelected: _selectedTypeIndex == 1,
                        onTap: () => setState(() => _selectedTypeIndex = 1),
                        activeColor: AppColors.purple,
                        activeTextColor: Colors.white,
                      ),
                      const SizedBox(width: 10),
                      _buildPillOption(
                        label: 'Group',
                        isSelected: _selectedTypeIndex == 2,
                        onTap: () => setState(() => _selectedTypeIndex = 2),
                        activeColor: AppColors.purple,
                        activeTextColor: Colors.white,
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),

                  // Visibility matching reference image (College Only, Public, Invite)
                  Text('Visibility', style: AppTextStyles.h4.copyWith(fontSize: 13)),
                  const SizedBox(height: 8),
                  LayoutBuilder(
                    builder: (context, visConstraints) {
                      final isNarrow = visConstraints.maxWidth < 380;
                      if (isNarrow) {
                        return Column(
                          children: [
                            Row(
                              children: [
                                _buildPillOption(
                                  label: 'College Only',
                                  icon: Icons.school_rounded,
                                  isSelected: _selectedVisibilityIndex == 0,
                                  onTap: () => setState(() => _selectedVisibilityIndex = 0),
                                  activeColor: AppColors.teal,
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                _buildPillOption(
                                  label: 'Public',
                                  icon: Icons.public_rounded,
                                  isSelected: _selectedVisibilityIndex == 1,
                                  onTap: () => setState(() => _selectedVisibilityIndex = 1),
                                  activeColor: AppColors.yellow,
                                ),
                                const SizedBox(width: 8),
                                _buildPillOption(
                                  label: 'Invite',
                                  icon: Icons.mail_rounded,
                                  isSelected: _selectedVisibilityIndex == 2,
                                  onTap: () => setState(() => _selectedVisibilityIndex = 2),
                                  activeColor: AppColors.orange,
                                  activeTextColor: Colors.white,
                                ),
                              ],
                            ),
                          ],
                        );
                      }
                      return Row(
                        children: [
                          _buildPillOption(
                            label: 'College Only',
                            icon: Icons.school_rounded,
                            isSelected: _selectedVisibilityIndex == 0,
                            onTap: () => setState(() => _selectedVisibilityIndex = 0),
                            activeColor: AppColors.teal,
                          ),
                          const SizedBox(width: 10),
                          _buildPillOption(
                            label: 'Public',
                            icon: Icons.public_rounded,
                            isSelected: _selectedVisibilityIndex == 1,
                            onTap: () => setState(() => _selectedVisibilityIndex = 1),
                            activeColor: AppColors.yellow,
                          ),
                          const SizedBox(width: 10),
                          _buildPillOption(
                            label: 'Invite',
                            icon: Icons.mail_rounded,
                            isSelected: _selectedVisibilityIndex == 2,
                            onTap: () => setState(() => _selectedVisibilityIndex = 2),
                            activeColor: AppColors.orange,
                            activeTextColor: Colors.white,
                          ),
                        ],
                      );
                    },
                  ),
                  const SizedBox(height: 18),

                  // Questions Mode matching reference image (Custom, Random)
                  Text('Questions', style: AppTextStyles.h4.copyWith(fontSize: 13)),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      _buildPillOption(
                        label: 'Custom',
                        icon: Icons.edit_note_rounded,
                        isSelected: _selectedQuestionModeIndex == 0,
                        onTap: () => setState(() => _selectedQuestionModeIndex = 0),
                        activeColor: AppColors.purple,
                        activeTextColor: Colors.white,
                      ),
                      const SizedBox(width: 10),
                      _buildPillOption(
                        label: 'Random',
                        icon: Icons.shuffle_rounded,
                        isSelected: _selectedQuestionModeIndex == 1,
                        onTap: () => setState(() => _selectedQuestionModeIndex = 1),
                        activeColor: AppColors.yellow,
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),

                  // Question Count, Difficulty & Duration Row
                  LayoutBuilder(
                    builder: (context, dropConstraints) {
                      final isNarrow = dropConstraints.maxWidth < 460;

                      final countCol = Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Question Count', style: AppTextStyles.h4.copyWith(fontSize: 13)),
                          const SizedBox(height: 6),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
                              border: Border.all(color: AppColors.border, width: 2),
                            ),
                            child: DropdownButtonHideUnderline(
                              child: DropdownButton<int>(
                                value: _questionCount,
                                isExpanded: true,
                                items: [1, 2, 3, 5, 10, 20].map((c) {
                                  return DropdownMenuItem(value: c, child: Text('$c Questions'));
                                }).toList(),
                                onChanged: (v) => setState(() => _questionCount = v ?? 3),
                              ),
                            ),
                          ),
                        ],
                      );

                      final diffCol = Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Difficulty', style: AppTextStyles.h4.copyWith(fontSize: 13)),
                          const SizedBox(height: 6),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
                              border: Border.all(color: AppColors.border, width: 2),
                            ),
                            child: DropdownButtonHideUnderline(
                              child: DropdownButton<String>(
                                value: _difficulty,
                                isExpanded: true,
                                items: ['Easy', 'Medium', 'Hard', 'Mixed'].map((d) {
                                  return DropdownMenuItem(value: d, child: Text(d));
                                }).toList(),
                                onChanged: (v) => setState(() => _difficulty = v ?? 'Medium'),
                              ),
                            ),
                          ),
                        ],
                      );

                      final durCol = Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Duration', style: AppTextStyles.h4.copyWith(fontSize: 13)),
                          const SizedBox(height: 6),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
                              border: Border.all(color: AppColors.border, width: 2),
                            ),
                            child: DropdownButtonHideUnderline(
                              child: DropdownButton<int>(
                                value: _durationMinutes,
                                isExpanded: true,
                                items: [15, 30, 45, 60, 90, 120, 180].map((d) {
                                  return DropdownMenuItem(value: d, child: Text('$d Min'));
                                }).toList(),
                                onChanged: (v) => setState(() => _durationMinutes = v ?? 60),
                              ),
                            ),
                          ),
                        ],
                      );

                      if (isNarrow) {
                        return Column(
                          children: [
                            countCol,
                            const SizedBox(height: 12),
                            diffCol,
                            const SizedBox(height: 12),
                            durCol,
                          ],
                        );
                      }

                      return Row(
                        children: [
                          Expanded(child: countCol),
                          const SizedBox(width: 12),
                          Expanded(child: diffCol),
                          const SizedBox(width: 12),
                          Expanded(child: durCol),
                        ],
                      );
                    },
                  ),
                  const SizedBox(height: 18),

                  // Language Support chips matching reference image: C++, Java, Python, Go, +1
                  Text('Language Support', style: AppTextStyles.h4.copyWith(fontSize: 13)),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: ['C++', 'Java', 'Python', 'Go', 'Rust', 'JavaScript', 'TypeScript', 'Dart'].map((lang) {
                      final isSelected = _selectedLanguages.contains(lang);
                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            if (isSelected) {
                              if (_selectedLanguages.length > 1) {
                                _selectedLanguages.remove(lang);
                              }
                            } else {
                              _selectedLanguages.add(lang);
                            }
                          });
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: isSelected ? AppColors.yellow : const Color(0xFFF7F7F0),
                            borderRadius: BorderRadius.circular(AppDimensions.radiusPill),
                            border: Border.all(color: AppColors.border, width: 1.5),
                            boxShadow: isSelected
                                ? const [
                                    BoxShadow(
                                      color: AppColors.shadow,
                                      offset: Offset(1.5, 1.5),
                                      blurRadius: 0,
                                    ),
                                  ]
                                : null,
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                isSelected ? Icons.check_circle_rounded : Icons.radio_button_unchecked_rounded,
                                size: 14,
                                color: AppColors.textPrimary,
                              ),
                              const SizedBox(width: 6),
                              Text(lang, style: AppTextStyles.button.copyWith(fontSize: 12)),
                            ],
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 28),

                  // Create Contest Button matching reference image: Yellow with thick border and arrow
                  NeoButton(
                    text: 'Create Contest →',
                    variant: NeoButtonVariant.primary,
                    height: 48,
                    isFullWidth: true,
                    onPressed: _handleCreateContest,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPillOption({
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
    IconData? icon,
    Color activeColor = AppColors.yellow,
    Color activeTextColor = AppColors.textPrimary,
  }) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          padding: const EdgeInsets.symmetric(vertical: 9, horizontal: 8),
          decoration: BoxDecoration(
            color: isSelected ? activeColor : const Color(0xFFF8F8F2),
            borderRadius: BorderRadius.circular(AppDimensions.radiusSmall),
            border: Border.all(color: AppColors.border, width: 1.5),
            boxShadow: isSelected
                ? const [
                    BoxShadow(
                      color: AppColors.shadow,
                      offset: Offset(2, 2),
                      blurRadius: 0,
                    ),
                  ]
                : null,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              if (icon != null) ...[
                Icon(
                  icon,
                  size: 14,
                  color: isSelected ? activeTextColor : AppColors.textSecondary,
                ),
                const SizedBox(width: 4),
              ],
              Flexible(
                child: Text(
                  label,
                  style: AppTextStyles.button.copyWith(
                    fontSize: 12,
                    color: isSelected ? activeTextColor : AppColors.textSecondary,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
