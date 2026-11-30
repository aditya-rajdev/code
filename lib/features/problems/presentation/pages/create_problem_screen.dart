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
import '../../../../core/widgets/neo_text_field.dart';
import '../../../../shared/layout/app_layout.dart';
import '../../../../shared/models/problem_model.dart';
import '../../../../shared/providers/problem_provider.dart';

class CreateProblemScreen extends ConsumerStatefulWidget {
  const CreateProblemScreen({super.key});

  @override
  ConsumerState<CreateProblemScreen> createState() => _CreateProblemScreenState();
}

class _CreateProblemScreenState extends ConsumerState<CreateProblemScreen> {
  final _titleController = TextEditingController(text: 'Subtree Sum Equalization');
  final _descController = TextEditingController(
    text: 'Given the root of a binary tree, return the maximum number of balanced subtrees with identical sums.',
  );
  final _inputFormatController = TextEditingController(text: 'Root node array representation of the binary tree.');
  final _outputFormatController = TextEditingController(text: 'Return integer count of balanced subtrees.');
  final _constraintsController = TextEditingController(text: '1 <= nodes <= 10^5\n-1000 <= Node.val <= 1000');
  final _tagsController = TextEditingController(text: 'Tree, Depth-First Search, Hash Table');

  ProblemDifficulty _difficulty = ProblemDifficulty.medium;
  int _points = 150;
  int _timeLimitMs = 1000;
  static const int _memoryLimitMb = 256;

  // Test cases: sample and hidden
  final List<TestCase> _sampleTestCases = [
    const TestCase(
      input: 'root = [5, 2, -3, 3, 1]',
      expectedOutput: '2',
      explanation: 'Subtrees rooted at left and right child equalize under modulo sum.',
      isHidden: false,
    ),
  ];

  final List<TestCase> _hiddenTestCases = [
    const TestCase(
      input: 'root = [1000, -500, -500, 0, 0, 0, 0]',
      expectedOutput: '3',
      isHidden: true,
    ),
  ];

  @override
  void dispose() {
    _titleController.dispose();
    _descController.dispose();
    _inputFormatController.dispose();
    _outputFormatController.dispose();
    _constraintsController.dispose();
    _tagsController.dispose();
    super.dispose();
  }

  void _handleSaveProblem() {
    final tags = _tagsController.text.split(',').map((t) => t.trim()).where((t) => t.isNotEmpty).toList();
    final constraints = _constraintsController.text.split('\n').where((c) => c.trim().isNotEmpty).toList();

    final newProblem = ProblemModel(
      id: 'p_custom_${DateTime.now().millisecondsSinceEpoch}',
      code: '${ref.read(problemListProvider).length + 1}',
      title: _titleController.text.isNotEmpty ? _titleController.text : 'Custom Coding Problem',
      difficulty: _difficulty,
      tags: tags.isNotEmpty ? tags : ['Algorithms', 'DSA'],
      description: _descController.text,
      inputFormat: _inputFormatController.text,
      outputFormat: _outputFormatController.text,
      constraints: constraints,
      sampleTestCases: _sampleTestCases,
      hiddenTestCases: _hiddenTestCases,
      timeLimitMs: _timeLimitMs,
      memoryLimitMb: _memoryLimitMb,
      points: _points,
    );

    ref.read(problemListProvider.notifier).addCustomProblem(newProblem);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Problem "${newProblem.title}" created with ${_sampleTestCases.length} sample & ${_hiddenTestCases.length} hidden test cases!'),
        backgroundColor: AppColors.green,
      ),
    );

    context.go(RouteNames.problems);
  }

  @override
  Widget build(BuildContext context) {
    return AppLayout(
      title: 'Create Custom Question',
      currentRoute: RouteNames.createProblem,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back_rounded),
        onPressed: () => context.go(RouteNames.problems),
      ),
      child: Center(
        child: SingleChildScrollView(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 820),
            child: NeoCard(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text('Custom Question Authoring Studio', style: AppTextStyles.h2.copyWith(fontSize: 22)),
                  Text(
                    'Author challenges with public sample test cases and hidden test cases for automated judge evaluation.',
                    style: AppTextStyles.bodySmall,
                  ),
                  const SizedBox(height: 20),

                  NeoTextField(
                    controller: _titleController,
                    labelText: 'Problem Title',
                    hintText: 'e.g. Subtree Sum Equalization',
                  ),
                  const SizedBox(height: 16),

                  LayoutBuilder(
                    builder: (context, constraints) {
                      final isNarrow = constraints.maxWidth < 540;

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
                              child: DropdownButton<ProblemDifficulty>(
                                value: _difficulty,
                                isExpanded: true,
                                items: ProblemDifficulty.values.map((d) {
                                  return DropdownMenuItem(
                                    value: d,
                                    child: Text(d.name.toUpperCase()),
                                  );
                                }).toList(),
                                onChanged: (v) => setState(() => _difficulty = v ?? ProblemDifficulty.medium),
                              ),
                            ),
                          ),
                        ],
                      );

                      final pointsCol = Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Marks / Points', style: AppTextStyles.h4.copyWith(fontSize: 13)),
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
                                value: _points,
                                isExpanded: true,
                                items: [50, 100, 150, 200, 250, 300].map((p) {
                                  return DropdownMenuItem(value: p, child: Text('$p Points'));
                                }).toList(),
                                onChanged: (v) => setState(() => _points = v ?? 150),
                              ),
                            ),
                          ),
                        ],
                      );

                      final timeCol = Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Time Limit', style: AppTextStyles.h4.copyWith(fontSize: 13)),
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
                                value: _timeLimitMs,
                                isExpanded: true,
                                items: [500, 1000, 2000, 5000].map((t) {
                                  return DropdownMenuItem(value: t, child: Text('${t}ms'));
                                }).toList(),
                                onChanged: (v) => setState(() => _timeLimitMs = v ?? 1000),
                              ),
                            ),
                          ),
                        ],
                      );

                      if (isNarrow) {
                        return Column(
                          children: [
                            diffCol,
                            const SizedBox(height: 12),
                            pointsCol,
                            const SizedBox(height: 12),
                            timeCol,
                          ],
                        );
                      }

                      return Row(
                        children: [
                          Expanded(child: diffCol),
                          const SizedBox(width: 14),
                          Expanded(child: pointsCol),
                          const SizedBox(width: 14),
                          Expanded(child: timeCol),
                        ],
                      );
                    },
                  ),
                  const SizedBox(height: 16),

                  NeoTextField(
                    controller: _tagsController,
                    labelText: 'Topic Tags (comma-separated)',
                    hintText: 'e.g. Tree, Dynamic Programming, Math',
                  ),
                  const SizedBox(height: 16),

                  NeoTextField(
                    controller: _descController,
                    labelText: 'Problem Statement & Description',
                    hintText: 'Describe the problem clearly...',
                    maxLines: 4,
                  ),
                  const SizedBox(height: 16),

                  LayoutBuilder(
                    builder: (context, formatConstraints) {
                      final isNarrow = formatConstraints.maxWidth < 480;

                      final inputFld = NeoTextField(
                        controller: _inputFormatController,
                        labelText: 'Input Format',
                        maxLines: 2,
                      );

                      final outputFld = NeoTextField(
                        controller: _outputFormatController,
                        labelText: 'Output Format',
                        maxLines: 2,
                      );

                      if (isNarrow) {
                        return Column(
                          children: [
                            inputFld,
                            const SizedBox(height: 14),
                            outputFld,
                          ],
                        );
                      }

                      return Row(
                        children: [
                          Expanded(child: inputFld),
                          const SizedBox(width: 14),
                          Expanded(child: outputFld),
                        ],
                      );
                    },
                  ),
                  const SizedBox(height: 16),

                  NeoTextField(
                    controller: _constraintsController,
                    labelText: 'Constraints (one per line)',
                    maxLines: 3,
                  ),
                  const SizedBox(height: 20),

                  _buildTestCaseManager(
                    title: 'Sample Test Cases (Publicly Visible to Contestants)',
                    testCases: _sampleTestCases,
                    badge: NeoBadge(text: 'PUBLIC', backgroundColor: AppColors.green, textColor: Colors.white),
                    onAdd: () {
                      setState(() {
                        _sampleTestCases.add(TestCase(
                          input: 'root = [1, 2, 3]',
                          expectedOutput: '1',
                          explanation: 'Single root with two leaf nodes.',
                          isHidden: false,
                        ));
                      });
                    },
                  ),
                  const SizedBox(height: 16),

                  _buildTestCaseManager(
                    title: 'Hidden Test Cases (Confidential Judge Evaluation Only)',
                    testCases: _hiddenTestCases,
                    badge: NeoBadge(text: 'HIDDEN / SECRET', backgroundColor: AppColors.purple, textColor: Colors.white),
                    onAdd: () {
                      setState(() {
                        _hiddenTestCases.add(TestCase(
                          input: 'root = [-1, -2, -3, 4, 5]',
                          expectedOutput: '0',
                          isHidden: true,
                        ));
                      });
                    },
                  ),
                  const SizedBox(height: 28),

                  NeoButton(
                    text: 'Publish Question to Problem Arena →',
                    variant: NeoButtonVariant.primary,
                    height: 48,
                    isFullWidth: true,
                    onPressed: _handleSaveProblem,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTestCaseManager({
    required String title,
    required List<TestCase> testCases,
    required Widget badge,
    required VoidCallback onAdd,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF8F8F2),
        borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
        border: Border.all(color: AppColors.border, width: 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          LayoutBuilder(
            builder: (context, boxConstraints) {
              final isSmall = boxConstraints.maxWidth < 450;
              if (isSmall) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        badge,
                        const SizedBox(width: 8),
                        Expanded(child: Text(title, style: AppTextStyles.h4.copyWith(fontSize: 13))),
                      ],
                    ),
                    const SizedBox(height: 8),
                    NeoButton(
                      text: '+ Add Case',
                      variant: NeoButtonVariant.light,
                      height: 30,
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      onPressed: onAdd,
                    ),
                  ],
                );
              }
              return Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Row(
                      children: [
                        badge,
                        const SizedBox(width: 8),
                        Expanded(child: Text(title, style: AppTextStyles.h4.copyWith(fontSize: 13))),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  NeoButton(
                    text: '+ Add Case',
                    variant: NeoButtonVariant.light,
                    height: 30,
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    onPressed: onAdd,
                  ),
                ],
              );
            },
          ),
          const SizedBox(height: 10),
          ...testCases.asMap().entries.map((entry) {
            final idx = entry.key + 1;
            final tc = entry.value;
            return Container(
              margin: const EdgeInsets.only(bottom: 8),
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(AppDimensions.radiusSmall),
                border: Border.all(color: AppColors.border, width: 1),
              ),
              child: Row(
                children: [
                  Text('Case $idx:', style: AppTextStyles.button.copyWith(fontSize: 12)),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text('In: ${tc.input}  |  Expected: ${tc.expectedOutput}', style: AppTextStyles.code.copyWith(fontSize: 11)),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }
}
