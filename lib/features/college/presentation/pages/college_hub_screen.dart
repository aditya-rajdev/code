import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../app/router/route_names.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_dimensions.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../../../../core/widgets/neo_badge.dart';
import '../../../../core/widgets/neo_button.dart';
import '../../../../core/widgets/neo_card.dart';
import '../../../../core/widgets/neo_dialog.dart';
import '../../../../shared/layout/app_layout.dart';
import '../../../../shared/models/contest_model.dart';
import '../../../../shared/providers/contest_provider.dart';

class CollegeHubScreen extends ConsumerStatefulWidget {
  const CollegeHubScreen({super.key});

  @override
  ConsumerState<CollegeHubScreen> createState() => _CollegeHubScreenState();
}

class _CollegeHubScreenState extends ConsumerState<CollegeHubScreen> {
  int _activeTab = 0; // 0: Hub & Contests, 1: Student Verification & Admin, 2: Campus Leaderboard

  @override
  Widget build(BuildContext context) {
    final contests = ref.watch(contestListProvider);
    final collegeContests = contests.where((c) => c.type == ContestType.college).toList();

    return AppLayout(
      title: 'College Arena — IIT Delhi',
      currentRoute: RouteNames.college,
      topbarActions: [
        NeoButton(
          text: '+ Host College Cup',
          variant: NeoButtonVariant.teal,
          height: 38,
          onPressed: () => context.go(RouteNames.createContest),
        ),
      ],
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // College Header Banner
            NeoCard(
              backgroundColor: const Color(0xFFE0F7F4),
              padding: const EdgeInsets.all(18),
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final isMobile = constraints.maxWidth < 620;

                  final logoAndTitle = Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Container(
                        width: 50,
                        height: 50,
                        decoration: BoxDecoration(
                          color: AppColors.teal,
                          borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
                          border: Border.all(color: AppColors.border, width: 2),
                        ),
                        child: const Icon(Icons.school_rounded, size: 28, color: AppColors.textPrimary),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Wrap(
                              crossAxisAlignment: WrapCrossAlignment.center,
                              spacing: 8,
                              runSpacing: 4,
                              children: [
                                Text('Indian Institute of Technology Delhi', style: AppTextStyles.h2.copyWith(fontSize: 18)),
                                NeoBadge(text: 'VERIFIED CAMPUS', backgroundColor: AppColors.teal),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Campus Admin Portal • 840 Verified Coders • CSE, ECE, Mech & Math Departments',
                              style: AppTextStyles.bodySmall,
                            ),
                          ],
                        ),
                      ),
                    ],
                  );

                  final importBtn = NeoButton(
                    text: 'Import Students (CSV)',
                    variant: NeoButtonVariant.light,
                    height: 38,
                    isFullWidth: isMobile,
                    icon: const Icon(Icons.upload_file_rounded, size: 18),
                    onPressed: () => _showCsvImportDialog(context),
                  );

                  if (isMobile) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        logoAndTitle,
                        const SizedBox(height: 14),
                        importBtn,
                      ],
                    );
                  }

                  return Row(
                    children: [
                      Expanded(child: logoAndTitle),
                      const SizedBox(width: 16),
                      importBtn,
                    ],
                  );
                },
              ),
            ),
            const SizedBox(height: 16),

            // Tab Bar: 0: Contests, 1: Student Verification, 2: Campus Standings
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _buildTabButton(0, 'Campus Contests'),
                  const SizedBox(width: 8),
                  _buildTabButton(1, 'Student Verification & Eligibility'),
                  const SizedBox(width: 8),
                  _buildTabButton(2, 'Department Standings'),
                ],
              ),
            ),
            const SizedBox(height: 16),

            if (_activeTab == 0) ..._buildCampusContestsTab(collegeContests),
            if (_activeTab == 1) ..._buildStudentVerificationTab(),
            if (_activeTab == 2) ..._buildDepartmentStandingsTab(),
          ],
        ),
      ),
    );
  }

  Widget _buildTabButton(int index, String label) {
    final isSelected = _activeTab == index;
    return GestureDetector(
      onTap: () => setState(() => _activeTab = index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.yellow : AppColors.cardLight,
          borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
          border: Border.all(color: AppColors.border, width: 1.5),
          boxShadow: isSelected
              ? const [
                  BoxShadow(color: AppColors.shadow, offset: Offset(2, 2), blurRadius: 0),
                ]
              : null,
        ),
        child: Text(
          label,
          style: AppTextStyles.button.copyWith(
            fontSize: 13,
            color: isSelected ? AppColors.textPrimary : AppColors.textSecondary,
          ),
        ),
      ),
    );
  }

  List<Widget> _buildCampusContestsTab(List<ContestModel> contests) {
    return [
      NeoCard(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Exclusive IIT Delhi Coding Competitions', style: AppTextStyles.h3.copyWith(fontSize: 17)),
            const SizedBox(height: 6),
            Text(
              'Only verified IIT Delhi student accounts can register and enter the contest lobby.',
              style: AppTextStyles.bodySmall,
            ),
            const SizedBox(height: 16),

            ...contests.map((c) {
              return Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: const Color(0xFFFBFBF8),
                  borderRadius: BorderRadius.circular(AppDimensions.radiusSmall),
                  border: Border.all(color: AppColors.border, width: 1.5),
                ),
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final isMobileCard = constraints.maxWidth < 540;

                    final info = Row(
                      children: [
                        Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: AppColors.teal,
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: AppColors.border, width: 1.5),
                          ),
                          child: const Icon(Icons.account_balance_rounded, color: Colors.white, size: 22),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(c.title, style: AppTextStyles.h4),
                              Text('${c.organizer} • ${c.durationMinutes}m • ${c.participantsCount} Verified Students', style: AppTextStyles.bodySmall),
                            ],
                          ),
                        ),
                      ],
                    );

                    final actionRow = LayoutBuilder(
                      builder: (context, actConstraints) {
                        final isNarrow = actConstraints.maxWidth < 280;
                        if (isNarrow) {
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Row(
                                children: [
                                  NeoBadge(text: 'ELIGIBLE ✔', backgroundColor: AppColors.green, textColor: Colors.white),
                                ],
                              ),
                              const SizedBox(height: 8),
                              NeoButton(
                                text: 'Enter Arena →',
                                variant: NeoButtonVariant.primary,
                                height: 34,
                                isFullWidth: true,
                                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                                onPressed: () => context.go(RouteNames.ide),
                              ),
                            ],
                          );
                        }

                        return Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            NeoBadge(text: 'ELIGIBLE ✔', backgroundColor: AppColors.green, textColor: Colors.white),
                            NeoButton(
                              text: 'Enter Arena →',
                              variant: NeoButtonVariant.primary,
                              height: 34,
                              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                              onPressed: () => context.go(RouteNames.ide),
                            ),
                          ],
                        );
                      },
                    );

                    if (isMobileCard) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          info,
                          const SizedBox(height: 12),
                          actionRow,
                        ],
                      );
                    }

                    return Row(
                      children: [
                        Expanded(child: info),
                        const SizedBox(width: 12),
                        NeoBadge(text: 'ELIGIBLE ✔', backgroundColor: AppColors.green, textColor: Colors.white),
                        const SizedBox(width: 12),
                        NeoButton(
                          text: 'Enter Arena →',
                          variant: NeoButtonVariant.primary,
                          height: 36,
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                          onPressed: () => context.go(RouteNames.ide),
                        ),
                      ],
                    );
                  },
                ),
              );
            }),
          ],
        ),
      ),
    ];
  }

  List<Widget> _buildStudentVerificationTab() {
    return [
      NeoCard(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    'Pending Student Approvals',
                    style: AppTextStyles.h3.copyWith(fontSize: 17),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(width: 8),
                NeoBadge(text: '3 PENDING', backgroundColor: AppColors.orange, textColor: Colors.white),
              ],
            ),
            const SizedBox(height: 14),

            _buildStudentApprovalRow('Kunal Shah', '2023CSB1042', 'CSE Dept', 'Sem 5', 'kunal@iitd.ac.in'),
            const Divider(height: 18),
            _buildStudentApprovalRow('Ananya Roy', '2022EE1098', 'ECE Dept', 'Sem 7', 'ananya@iitd.ac.in'),
            const Divider(height: 18),
            _buildStudentApprovalRow('Sameer Joshi', '2024MT6012', 'Math & Comp', 'Sem 3', 'sameer@iitd.ac.in'),
          ],
        ),
      ),
    ];
  }

  Widget _buildStudentApprovalRow(String name, String roll, String dept, String sem, String email) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = constraints.maxWidth < 480;

        final avatarAndDetails = Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: AppColors.purple,
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.border, width: 1.5),
              ),
              child: Center(
                child: Text(name[0], style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name, style: AppTextStyles.h4.copyWith(fontSize: 14)),
                  Text(
                    '$roll • $dept • $sem ($email)',
                    style: AppTextStyles.bodySmall,
                    overflow: TextOverflow.ellipsis,
                    maxLines: 2,
                  ),
                ],
              ),
            ),
          ],
        );

        final actionButtons = Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            NeoButton(
              text: 'Approve',
              variant: NeoButtonVariant.teal,
              height: 32,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Approved student $name!')),
                );
              },
            ),
            const SizedBox(width: 8),
            NeoButton(
              text: 'Reject',
              variant: NeoButtonVariant.light,
              height: 32,
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              onPressed: () {},
            ),
          ],
        );

        if (isMobile) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              avatarAndDetails,
              const SizedBox(height: 10),
              actionButtons,
            ],
          );
        }

        return Row(
          children: [
            Expanded(child: avatarAndDetails),
            const SizedBox(width: 8),
            actionButtons,
          ],
        );
      },
    );
  }

  List<Widget> _buildDepartmentStandingsTab() {
    return [
      NeoCard(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Inter-Department Championship Standings', style: AppTextStyles.h3.copyWith(fontSize: 17)),
            const SizedBox(height: 14),

            _buildDeptRow(1, 'Computer Science & Engineering', '14,820 Pts', '92% Win Rate', AppColors.yellow),
            const SizedBox(height: 8),
            _buildDeptRow(2, 'Mathematics & Computing', '12,450 Pts', '86% Win Rate', AppColors.teal),
            const SizedBox(height: 8),
            _buildDeptRow(3, 'Electrical Engineering', '10,910 Pts', '79% Win Rate', AppColors.orange),
            const SizedBox(height: 8),
            _buildDeptRow(4, 'Mechanical Engineering', '8,340 Pts', '68% Win Rate', const Color(0xFFF7F7F0)),
          ],
        ),
      ),
    ];
  }

  Widget _buildDeptRow(int rank, String dept, String score, String winRate, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(AppDimensions.radiusSmall),
        border: Border.all(color: AppColors.border, width: 1.5),
      ),
      child: Row(
        children: [
          Text('#$rank', style: AppTextStyles.h3.copyWith(fontSize: 16)),
          const SizedBox(width: 14),
          Expanded(child: Text(dept, style: AppTextStyles.h4.copyWith(fontSize: 14))),
          Text(score, style: AppTextStyles.h3.copyWith(fontSize: 15, color: AppColors.purple)),
          const SizedBox(width: 16),
          Text(winRate, style: AppTextStyles.bodySmall),
        ],
      ),
    );
  }

  void _showCsvImportDialog(BuildContext context) {
    NeoDialog.show(
      context: context,
      title: 'Import College Students (CSV)',
      headerColor: AppColors.teal,
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Upload a CSV file with the following column headers:', style: AppTextStyles.bodyMedium),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(10),
            color: const Color(0xFFF7F7F0),
            child: Text('student_id, full_name, email, department, semester', style: AppTextStyles.code.copyWith(fontSize: 12)),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade400, width: 2, style: BorderStyle.solid),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Center(
              child: Column(
                children: [
                  Icon(Icons.cloud_upload_outlined, size: 36, color: AppColors.teal),
                  SizedBox(height: 8),
                  Text('Drag & drop students.csv here, or click to browse'),
                ],
              ),
            ),
          ),
        ],
      ),
      actions: [
        TextButton(onPressed: () => Navigator.of(context).pop(), child: const Text('Cancel')),
        NeoButton(
          text: 'Upload & Verify Students',
          variant: NeoButtonVariant.teal,
          height: 38,
          onPressed: () {
            Navigator.of(context).pop();
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Successfully imported 84 students from CSV!'), backgroundColor: AppColors.green),
            );
          },
        ),
      ],
    );
  }
}
