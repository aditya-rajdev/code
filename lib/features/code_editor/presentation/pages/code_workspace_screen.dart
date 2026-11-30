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
import '../../domain/editor_language.dart';
import '../providers/editor_state_provider.dart';
import '../widgets/code_editor_view.dart';
import '../../../../shared/data/mock_data.dart';
import '../../../../shared/models/problem_model.dart';

class CodeWorkspaceScreen extends ConsumerWidget {
  const CodeWorkspaceScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final editorState = ref.watch(editorProvider);
    final editorNotifier = ref.read(editorProvider.notifier);
    final problems = MockData.problems;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Top Header Bar matching reference image:
              // </> CodeArena, Time Left: 01:23:17, Fullscreen toggle
              _buildWorkspaceHeader(context, editorState, editorNotifier),
              const SizedBox(height: 10),

              // Main Workspace Split: Left Problem Panel, Right Code Editor & Execution Panel
              Expanded(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final isMobile = constraints.maxWidth < 900;

                    if (isMobile) {
                      return DefaultTabController(
                        length: 2,
                        child: Column(
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                color: AppColors.cardLight,
                                borderRadius: BorderRadius.circular(AppDimensions.radiusSmall),
                                border: Border.all(color: AppColors.border, width: 1.5),
                              ),
                              child: const TabBar(
                                labelColor: AppColors.textPrimary,
                                indicatorColor: AppColors.yellow,
                                tabs: [
                                  Tab(text: 'Problem Statement'),
                                  Tab(text: 'Code & Run'),
                                ],
                              ),
                            ),
                            const SizedBox(height: 8),
                            Expanded(
                              child: TabBarView(
                                children: [
                                  _buildProblemLeftPanel(context, editorState, editorNotifier, problems),
                                  _buildEditorRightPanel(context, editorState, editorNotifier),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    }

                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        // Left Panel (42% width)
                        Expanded(
                          flex: 42,
                          child: _buildProblemLeftPanel(context, editorState, editorNotifier, problems),
                        ),
                        const SizedBox(width: 12),

                        // Right Panel (58% width)
                        Expanded(
                          flex: 58,
                          child: _buildEditorRightPanel(context, editorState, editorNotifier),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildWorkspaceHeader(
    BuildContext context,
    EditorState state,
    EditorNotifier notifier,
  ) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = constraints.maxWidth < 620;
        final isVeryNarrow = constraints.maxWidth < 400;

        return NeoCard(
          padding: EdgeInsets.symmetric(horizontal: isVeryNarrow ? 8 : 14, vertical: 8),
          borderRadius: AppDimensions.radiusMedium,
          child: Row(
            children: [
              IconButton(
                icon: const Icon(Icons.arrow_back_rounded, size: 20),
                tooltip: 'Back to Dashboard',
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
                onPressed: () => context.go(RouteNames.dashboard),
              ),
              const SizedBox(width: 4),

              // </> CodeArena logo pill
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.yellow,
                  borderRadius: BorderRadius.circular(AppDimensions.radiusSmall),
                  border: Border.all(color: AppColors.border, width: 1.5),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      '</>',
                      style: TextStyle(fontWeight: FontWeight.w900, fontSize: 13),
                    ),
                    if (!isVeryNarrow) ...[
                      const SizedBox(width: 5),
                      Text(
                        'CodeArena',
                        style: AppTextStyles.h4.copyWith(fontSize: 13),
                      ),
                    ],
                  ],
                ),
              ),

              // Demo Mode pill (hide on narrow viewports)
              if (!isMobile) ...[
                const SizedBox(width: 12),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE8F5E9),
                    borderRadius: BorderRadius.circular(AppDimensions.radiusPill),
                    border: Border.all(color: AppColors.border, width: 1),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.speed_rounded, size: 14, color: AppColors.green),
                      const SizedBox(width: 4),
                      Text(
                        'Judge Sandbox (Demo Mode)',
                        style: AppTextStyles.bodySmall.copyWith(
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ],
                  ),
                ),
              ],

              const Spacer(),

              // Time Left matching reference image
              Flexible(
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: isVeryNarrow ? 6 : 12,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF6F6F0),
                    borderRadius: BorderRadius.circular(AppDimensions.radiusPill),
                    border: Border.all(color: AppColors.border, width: 1.5),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.access_time_rounded, size: 14, color: AppColors.textPrimary),
                      const SizedBox(width: 4),
                      Flexible(
                        child: Text(
                          isVeryNarrow ? '01:23:17' : 'Time Left: 01:23:17',
                          style: AppTextStyles.button.copyWith(fontSize: 11),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 4),

              // Fullscreen expand button
              IconButton(
                icon: Icon(
                  state.isFullscreen ? Icons.fullscreen_exit_rounded : Icons.fullscreen_rounded,
                  color: AppColors.textPrimary,
                  size: 20,
                ),
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
                tooltip: 'Fullscreen Toggle',
                onPressed: () => notifier.toggleFullscreen(),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildProblemLeftPanel(
    BuildContext context,
    EditorState state,
    EditorNotifier notifier,
    List<ProblemModel> problems,
  ) {
    final problem = state.currentProblem;

    return NeoCard(
      padding: const EdgeInsets.all(16),
      borderRadius: AppDimensions.radiusMedium,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Problem List Header & Quick Problem Switcher matching reference image
          Text('Problem List', style: AppTextStyles.h4.copyWith(fontSize: 13)),
          const SizedBox(height: 8),

          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: problems.map((p) {
                final isSelected = p.id == problem.id;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: GestureDetector(
                    onTap: () => notifier.selectProblem(p),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: isSelected ? AppColors.blue.withValues(alpha: 0.3) : const Color(0xFFF5F5ED),
                        borderRadius: BorderRadius.circular(AppDimensions.radiusSmall),
                        border: Border.all(
                          color: isSelected ? AppColors.border : Colors.grey.shade400,
                          width: isSelected ? 2 : 1,
                        ),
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
                        children: [
                          Text('${p.code}. ', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                          Text(p.title, style: AppTextStyles.button.copyWith(fontSize: 12)),
                        ],
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 14),
          const Divider(),
          const SizedBox(height: 12),

          // Problem Description View matching reference image
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          'A. ${problem.title}',
                          style: AppTextStyles.h2.copyWith(fontSize: 20),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const SizedBox(width: 8),
                      NeoBadge(
                        text: problem.difficulty.name.toUpperCase(),
                        backgroundColor: problem.difficulty == ProblemDifficulty.easy
                            ? AppColors.green
                            : problem.difficulty == ProblemDifficulty.medium
                                ? AppColors.yellow
                                : AppColors.red,
                        textColor: problem.difficulty == ProblemDifficulty.medium
                            ? AppColors.textPrimary
                            : Colors.white,
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  Text(
                    problem.description,
                    style: AppTextStyles.bodyMedium.copyWith(height: 1.5),
                  ),
                  const SizedBox(height: 16),

                  Text('Input Format', style: AppTextStyles.h4.copyWith(fontSize: 14)),
                  const SizedBox(height: 4),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF7F7F0),
                      borderRadius: BorderRadius.circular(AppDimensions.radiusSmall),
                      border: Border.all(color: AppColors.border, width: 1),
                    ),
                    child: Text(problem.inputFormat, style: AppTextStyles.bodySmall),
                  ),
                  const SizedBox(height: 14),

                  Text('Constraints', style: AppTextStyles.h4.copyWith(fontSize: 14)),
                  const SizedBox(height: 4),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: problem.constraints.map((c) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 3),
                        child: Text('• $c', style: AppTextStyles.code.copyWith(fontSize: 12)),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 14),

                  Text('Sample Test Cases', style: AppTextStyles.h4.copyWith(fontSize: 14)),
                  const SizedBox(height: 6),
                  ...problem.sampleTestCases.asMap().entries.map((entry) {
                    final idx = entry.key + 1;
                    final tc = entry.value;
                    return Container(
                      margin: const EdgeInsets.only(bottom: 10),
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF7F7F0),
                        borderRadius: BorderRadius.circular(AppDimensions.radiusSmall),
                        border: Border.all(color: AppColors.border, width: 1),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Example $idx:', style: AppTextStyles.button.copyWith(fontSize: 11)),
                          const SizedBox(height: 4),
                          Text('Input: ${tc.input}', style: AppTextStyles.code.copyWith(fontSize: 11)),
                          Text('Output: ${tc.expectedOutput}', style: AppTextStyles.code.copyWith(fontSize: 11)),
                          if (tc.explanation != null) ...[
                            const SizedBox(height: 2),
                            Text('Explanation: ${tc.explanation}', style: AppTextStyles.bodySmall.copyWith(fontSize: 11)),
                          ],
                        ],
                      ),
                    );
                  }),
                  const SizedBox(height: 10),

                  NeoButton(
                    text: 'Start Coding →',
                    variant: NeoButtonVariant.purple,
                    height: 40,
                    onPressed: () {
                      notifier.setBottomTab(EditorBottomTab.testCases);
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEditorRightPanel(
    BuildContext context,
    EditorState state,
    EditorNotifier notifier,
  ) {
    return NeoCard(
      padding: EdgeInsets.zero,
      borderRadius: AppDimensions.radiusMedium,
      backgroundColor: AppColors.codeEditorBg,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppDimensions.radiusMedium - 2),
        child: Column(
          children: [
            // Editor Toolbar matching reference image:
            // Language selector dropdown, Run > (Green), Submit 🚀 (Black)
            LayoutBuilder(
              builder: (context, barConstraints) {
                final isNarrow = barConstraints.maxWidth < 450;

                return Container(
                  padding: EdgeInsets.symmetric(horizontal: isNarrow ? 8 : 14, vertical: 8),
                  decoration: const BoxDecoration(
                    color: Color(0xFF22232E),
                    border: Border(bottom: BorderSide(color: AppColors.border, width: 2)),
                  ),
                  child: Row(
                    children: [
                      // Language Selector Dropdown
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: const Color(0xFF2C2D38),
                          borderRadius: BorderRadius.circular(AppDimensions.radiusSmall),
                          border: Border.all(color: const Color(0xFF45475A), width: 1.5),
                        ),
                        child: DropdownButtonHideUnderline(
                          child: DropdownButton<String>(
                            value: state.selectedLanguage.id,
                            dropdownColor: const Color(0xFF22232E),
                            icon: const Icon(Icons.arrow_drop_down, color: Colors.white, size: 18),
                            items: EditorLanguage.supportedLanguages.map((lang) {
                              return DropdownMenuItem<String>(
                                value: lang.id,
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    const Icon(Icons.code_rounded, size: 14, color: AppColors.yellow),
                                    const SizedBox(width: 6),
                                    Text(
                                      lang.name,
                                      style: AppTextStyles.button.copyWith(color: Colors.white, fontSize: 12),
                                    ),
                                  ],
                                ),
                              );
                            }).toList(),
                            onChanged: (langId) {
                              if (langId != null) {
                                final lang = EditorLanguage.findById(langId);
                                notifier.changeLanguage(lang);
                              }
                            },
                          ),
                        ),
                      ),

                      const Spacer(),

                      // Reset code icon button
                      IconButton(
                        icon: const Icon(Icons.refresh_rounded, color: Colors.white70, size: 18),
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(minWidth: 28, minHeight: 28),
                        tooltip: 'Reset to Starter Code',
                        onPressed: () => notifier.resetCode(),
                      ),
                      const SizedBox(width: 6),

                      // Run Button (Green NeoButton) matching reference image
                      NeoButton(
                        text: 'Run >',
                        variant: NeoButtonVariant.green,
                        height: 34,
                        padding: EdgeInsets.symmetric(horizontal: isNarrow ? 10 : 16, vertical: 4),
                        isLoading: state.executionStatus == ExecutionStatus.running,
                        onPressed: () => notifier.runCode(),
                      ),
                      const SizedBox(width: 6),

                      // Submit Button (Black/White NeoButton) matching reference image
                      NeoButton(
                        text: isNarrow ? 'Submit' : 'Submit 🚀',
                        variant: NeoButtonVariant.dark,
                        height: 34,
                        padding: EdgeInsets.symmetric(horizontal: isNarrow ? 10 : 16, vertical: 4),
                        isLoading: state.executionStatus == ExecutionStatus.running,
                        onPressed: () => notifier.submitSolution(),
                      ),
                    ],
                  ),
                );
              },
            ),

            // Code Editor
            Expanded(
              child: CodeEditorView(
                key: ValueKey('${state.currentProblem.id}_${state.selectedLanguage.id}'),
                initialCode: state.currentCode,
                language: state.selectedLanguage,
                onCodeChanged: (code) => notifier.updateCode(code),
              ),
            ),

            // Bottom Panel: Test Cases / Output / Custom Input matching reference image
            _buildEditorBottomPanel(context, state, notifier),
          ],
        ),
      ),
    );
  }

  Widget _buildEditorBottomPanel(
    BuildContext context,
    EditorState state,
    EditorNotifier notifier,
  ) {
    return Container(
      decoration: const BoxDecoration(
        color: Color(0xFF1E1F29),
        border: Border(top: BorderSide(color: AppColors.border, width: 2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          // Tab Switchers: Test Cases, Output, Custom Input matching reference image
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            color: const Color(0xFF161720),
            child: Row(
              children: [
                _buildBottomTabItem(
                  title: 'Test Cases',
                  isActive: state.selectedBottomTab == EditorBottomTab.testCases,
                  onTap: () => notifier.setBottomTab(EditorBottomTab.testCases),
                ),
                const SizedBox(width: 8),
                _buildBottomTabItem(
                  title: 'Output',
                  isActive: state.selectedBottomTab == EditorBottomTab.output,
                  onTap: () => notifier.setBottomTab(EditorBottomTab.output),
                ),
                const SizedBox(width: 8),
                _buildBottomTabItem(
                  title: 'Custom Input',
                  isActive: state.selectedBottomTab == EditorBottomTab.customInput,
                  onTap: () => notifier.setBottomTab(EditorBottomTab.customInput),
                ),
                const Spacer(),

                // Status info matching reference image: "✔ All Test Cases Passed" | "Runtime: 45ms | Memory: 42MB"
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.green.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(4),
                    border: Border.all(color: AppColors.green, width: 1),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.check_circle_rounded, color: AppColors.green, size: 14),
                      const SizedBox(width: 4),
                      Text(
                        'All Test Cases Passed',
                        style: AppTextStyles.button.copyWith(color: AppColors.green, fontSize: 11),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 10),
                Text(
                  'Runtime: ${state.runtimeMs}ms | Memory: ${state.memoryMb}MB',
                  style: AppTextStyles.code.copyWith(color: const Color(0xFFA0A0AB), fontSize: 11),
                ),
              ],
            ),
          ),

          // Tab Content Area
          Container(
            height: 120,
            padding: const EdgeInsets.all(12),
            child: _buildBottomTabContent(state, notifier),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomTabItem({
    required String title,
    required bool isActive,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(
          color: isActive ? const Color(0xFF2D2E3D) : Colors.transparent,
          borderRadius: BorderRadius.circular(4),
        ),
        child: Text(
          title,
          style: AppTextStyles.button.copyWith(
            fontSize: 12,
            color: isActive ? Colors.white : const Color(0xFF888899),
          ),
        ),
      ),
    );
  }

  Widget _buildBottomTabContent(EditorState state, EditorNotifier notifier) {
    switch (state.selectedBottomTab) {
      case EditorBottomTab.testCases:
        final tcs = state.currentProblem.sampleTestCases;
        return SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: List.generate(tcs.length, (i) {
                  final isSel = state.selectedTestCaseIndex == i;
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text('Case ${i + 1}'),
                      selected: isSel,
                      onSelected: (_) => notifier.setSelectedTestCase(i),
                      selectedColor: AppColors.purple,
                      labelStyle: TextStyle(color: isSel ? Colors.white : Colors.grey),
                      backgroundColor: const Color(0xFF2A2B36),
                    ),
                  );
                }),
              ),
              const SizedBox(height: 8),
              if (tcs.isNotEmpty) ...[
                Text('Input:', style: AppTextStyles.code.copyWith(color: Colors.white70, fontSize: 11)),
                Text(tcs[state.selectedTestCaseIndex].input, style: AppTextStyles.code.copyWith(color: AppColors.yellow, fontSize: 11)),
                const SizedBox(height: 4),
                Text('Expected:', style: AppTextStyles.code.copyWith(color: Colors.white70, fontSize: 11)),
                Text(tcs[state.selectedTestCaseIndex].expectedOutput, style: AppTextStyles.code.copyWith(color: AppColors.green, fontSize: 11)),
              ],
            ],
          ),
        );

      case EditorBottomTab.output:
        return SingleChildScrollView(
          child: SelectableText(
            state.consoleOutput,
            style: AppTextStyles.code.copyWith(
              color: const Color(0xFF81C784),
              fontSize: 12,
            ),
          ),
        );

      case EditorBottomTab.customInput:
        return TextFormField(
          initialValue: state.customInput,
          maxLines: 4,
          style: AppTextStyles.code.copyWith(color: Colors.white, fontSize: 12),
          decoration: const InputDecoration(
            hintText: 'Enter custom test input here...',
            hintStyle: TextStyle(color: Colors.grey),
            border: InputBorder.none,
          ),
          onChanged: (val) => notifier.setCustomInput(val),
        );

      case EditorBottomTab.submissions:
        return ListView(
          children: state.recentSubmissions.map((s) {
            return ListTile(
              dense: true,
              leading: const Icon(Icons.check_circle, color: AppColors.green, size: 16),
              title: Text('${s.statusText} (${s.language})', style: const TextStyle(color: Colors.white, fontSize: 12)),
              subtitle: Text('Runtime: ${s.runtimeMs}ms | Memory: ${s.memoryMb}MB', style: const TextStyle(color: Colors.grey, fontSize: 10)),
            );
          }).toList(),
        );
    }
  }
}
