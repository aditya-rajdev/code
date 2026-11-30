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
import '../../../../shared/providers/competition_provider.dart';
import '../../../code_editor/presentation/providers/editor_state_provider.dart';
import '../../../code_editor/presentation/widgets/code_editor_view.dart';

class Duel1v1Screen extends ConsumerWidget {
  const Duel1v1Screen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final duel = ref.watch(duelProvider);
    final duelNotifier = ref.read(duelProvider.notifier);
    final editorState = ref.watch(editorProvider);
    final editorNotifier = ref.read(editorProvider.notifier);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Top Header matching reference image:
              // 1v1 Duel Arena, Time Left: 00:12:45, Fullscreen
              NeoCard(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                borderRadius: AppDimensions.radiusMedium,
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final isMobileHeader = constraints.maxWidth < 560;
                    final isVeryNarrow = constraints.maxWidth < 420;

                    final backAndTitle = Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(minWidth: 30, minHeight: 30),
                          icon: const Icon(Icons.arrow_back_rounded, size: 20),
                          onPressed: () {
                            NeoDialog.show(
                              context: context,
                              title: 'Leave Active Duel?',
                              headerColor: AppColors.orange,
                              content: Text(
                                'Are you sure you want to exit the 1v1 Arena? Forfeiting will deduct rating points under competitive rules.',
                                style: AppTextStyles.bodyMedium,
                              ),
                              actions: [
                                TextButton(
                                  onPressed: () => Navigator.of(context).pop(),
                                  child: const Text('Stay in Duel'),
                                ),
                                NeoButton(
                                  text: 'Forfeit & Leave',
                                  variant: NeoButtonVariant.dark,
                                  height: 36,
                                  onPressed: () {
                                    Navigator.of(context).pop();
                                    context.go(RouteNames.dashboard);
                                  },
                                ),
                              ],
                            );
                          },
                        ),
                        const SizedBox(width: 2),
                        Container(
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            color: AppColors.orange,
                            borderRadius: BorderRadius.circular(6),
                            border: Border.all(color: AppColors.border, width: 1.5),
                          ),
                          child: const Icon(Icons.sports_kabaddi_rounded, size: 15, color: Colors.white),
                        ),
                        const SizedBox(width: 6),
                        Flexible(
                          child: Text(
                            isVeryNarrow ? '1v1 Duel' : '1v1 Duel Arena',
                            style: AppTextStyles.h3.copyWith(fontSize: 15),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        if (!isVeryNarrow) ...[
                          const SizedBox(width: 6),
                          NeoBadge(
                            text: duel.roomCode,
                            backgroundColor: AppColors.yellow,
                            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                          ),
                        ],
                      ],
                    );

                    final timerWidget = Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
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
                          Text(
                            duel.formattedTime,
                            style: AppTextStyles.button.copyWith(fontSize: 12),
                          ),
                        ],
                      ),
                    );

                    if (isMobileHeader) {
                      return Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Flexible(child: backAndTitle),
                          const SizedBox(width: 6),
                          timerWidget,
                        ],
                      );
                    }

                    return Row(
                      children: [
                        backAndTitle,
                        const Spacer(),
                        timerWidget,
                      ],
                    );
                  },
                ),
              ),
              const SizedBox(height: 10),

              // VS Duel Scoreboard Banner matching reference image:
              // Left: AdityaRaj (You) 320 | Center: VS | Right: CodeMaster 318 (Crown)
              _buildVsHeader(context, duel),
              const SizedBox(height: 10),

              // Problem & Anti-Cheat Strip matching reference image
              _buildProblemAndSecurityStrip(context, duelNotifier),
              const SizedBox(height: 10),

              // Coding Editor & Test Arena
              Expanded(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final isMobileLayout = constraints.maxWidth < 780;

                    final codeEditorWidget = NeoCard(
                      padding: EdgeInsets.zero,
                      borderRadius: AppDimensions.radiusMedium,
                      backgroundColor: AppColors.codeEditorBg,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(AppDimensions.radiusMedium - 2),
                        child: Column(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                              color: const Color(0xFF22232E),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      'Solution.java',
                                      style: AppTextStyles.code.copyWith(color: Colors.white70, fontSize: 11),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                  NeoButton(
                                    text: 'Run >',
                                    variant: NeoButtonVariant.green,
                                    height: 30,
                                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                    onPressed: () => editorNotifier.runCode(),
                                  ),
                                  const SizedBox(width: 6),
                                  NeoButton(
                                    text: 'Submit 🚀',
                                    variant: NeoButtonVariant.primary,
                                    height: 30,
                                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                    onPressed: () {
                                      editorNotifier.submitSolution();
                                      duelNotifier.submitPlayerScore(25);
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        const SnackBar(
                                          content: Text('Submission Accepted! +25 Points in Duel!'),
                                          backgroundColor: AppColors.green,
                                        ),
                                      );
                                    },
                                  ),
                                ],
                              ),
                            ),
                            Expanded(
                              child: CodeEditorView(
                                key: ValueKey('duel_${editorState.selectedLanguage.id}'),
                                initialCode: editorState.currentCode,
                                language: editorState.selectedLanguage,
                                onCodeChanged: (c) => editorNotifier.updateCode(c),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );

                    final telemetryWidget = _buildDuelTelemetryPanel(context, duel, editorState);

                    if (isMobileLayout) {
                      return DefaultTabController(
                        length: 2,
                        child: Column(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(4),
                              decoration: BoxDecoration(
                                color: const Color(0xFFF0F0EB),
                                borderRadius: BorderRadius.circular(AppDimensions.radiusSmall),
                                border: Border.all(color: AppColors.border, width: 1.5),
                              ),
                              child: const TabBar(
                                labelColor: AppColors.textPrimary,
                                unselectedLabelColor: AppColors.textSecondary,
                                indicator: BoxDecoration(
                                  color: AppColors.yellow,
                                  borderRadius: BorderRadius.all(Radius.circular(6)),
                                ),
                                tabs: [
                                  Tab(text: 'Code Workspace'),
                                  Tab(text: 'Live Telemetry & Feed'),
                                ],
                              ),
                            ),
                            const SizedBox(height: 8),
                            Expanded(
                              child: TabBarView(
                                children: [
                                  codeEditorWidget,
                                  SingleChildScrollView(child: telemetryWidget),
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
                        Expanded(
                          flex: 70,
                          child: codeEditorWidget,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          flex: 30,
                          child: telemetryWidget,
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

  Widget _buildVsHeader(BuildContext context, DuelState duel) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isNarrow = constraints.maxWidth < 420;
        return NeoCard(
          padding: EdgeInsets.symmetric(
            horizontal: isNarrow ? 8 : 24,
            vertical: isNarrow ? 10 : 14,
          ),
          borderRadius: AppDimensions.radiusMedium,
          backgroundColor: AppColors.cardLight,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Player 1 (You)
              Expanded(
                child: _buildPlayerProfile(
                  avatar: duel.player1.avatarLetter,
                  name: '${duel.player1.username}\n(You)',
                  score: duel.player1.score,
                  isLeading: duel.player1.score >= duel.player2.score,
                  hasCrown: false,
                  isNarrow: isNarrow,
                ),
              ),

              // Big VS Text matching reference image
              Container(
                margin: EdgeInsets.symmetric(horizontal: isNarrow ? 4 : 8),
                padding: EdgeInsets.symmetric(
                  horizontal: isNarrow ? 10 : 16,
                  vertical: isNarrow ? 6 : 8,
                ),
                decoration: BoxDecoration(
                  color: AppColors.yellow,
                  borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
                  border: Border.all(color: AppColors.border, width: 2.5),
                  boxShadow: const [
                    BoxShadow(
                      color: AppColors.shadow,
                      offset: Offset(3, 3),
                      blurRadius: 0,
                    ),
                  ],
                ),
                child: Text(
                  'VS',
                  style: AppTextStyles.h1.copyWith(
                    fontSize: isNarrow ? 20 : 28,
                    fontWeight: FontWeight.w900,
                    letterSpacing: isNarrow ? 1 : 2,
                  ),
                ),
              ),

              // Player 2 (Opponent) with Crown matching reference image
              Expanded(
                child: _buildPlayerProfile(
                  avatar: duel.player2.avatarLetter,
                  name: duel.player2.username,
                  score: duel.player2.score,
                  isLeading: duel.player2.score > duel.player1.score,
                  hasCrown: true,
                  isNarrow: isNarrow,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildPlayerProfile({
    required String avatar,
    required String name,
    required int score,
    required bool isLeading,
    required bool hasCrown,
    bool isNarrow = false,
  }) {
    final avatarSize = isNarrow ? 40.0 : 54.0;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Stack(
          clipBehavior: Clip.none,
          alignment: Alignment.center,
          children: [
            Container(
              width: avatarSize,
              height: avatarSize,
              decoration: BoxDecoration(
                color: AppColors.purple,
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.border, width: 2.5),
                boxShadow: const [
                  BoxShadow(
                    color: AppColors.shadow,
                    offset: Offset(2.5, 2.5),
                    blurRadius: 0,
                  ),
                ],
              ),
              child: Center(
                child: Text(
                  avatar,
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: isNarrow ? 16 : 22,
                  ),
                ),
              ),
            ),
            if (hasCrown)
              Positioned(
                top: isNarrow ? -12 : -14,
                child: Icon(
                  Icons.workspace_premium_rounded,
                  color: AppColors.yellow,
                  size: isNarrow ? 18 : 22,
                ),
              ),
          ],
        ),
        SizedBox(height: isNarrow ? 4 : 6),
        Text(
          name,
          textAlign: TextAlign.center,
          style: AppTextStyles.button.copyWith(fontSize: isNarrow ? 11 : 13),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        SizedBox(height: isNarrow ? 2 : 4),
        Text(
          '$score',
          style: AppTextStyles.h2.copyWith(
            fontSize: isNarrow ? 18 : 24,
            color: isLeading ? AppColors.purple : AppColors.textPrimary,
          ),
        ),
      ],
    );
  }

  Widget _buildProblemAndSecurityStrip(BuildContext context, DuelNotifier notifier) {
    return Column(
      children: [
        // Problem banner matching reference image: "Problem: Two Sum (Easy)", "View ->"
        NeoCard(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          borderRadius: AppDimensions.radiusMedium,
          child: Row(
            children: [
              Expanded(
                child: Text(
                  'Problem: Two Sum (Easy)',
                  style: AppTextStyles.h3.copyWith(fontSize: 15),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: 8),
              NeoButton(
                text: 'View →',
                variant: NeoButtonVariant.purple,
                height: 36,
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                onPressed: () => context.go(RouteNames.ide),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),

        // Anti-Cheat strip matching reference image: "(i) No screenshots. No copy. Just Code."
        NeoCard(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          borderRadius: AppDimensions.radiusMedium,
          backgroundColor: const Color(0xFFF5F5ED),
          child: Row(
            children: [
              const Icon(Icons.info_outline_rounded, size: 18, color: AppColors.purple),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  'No screenshots. No copy. Just Code. (Tab-switches and blur events logged)',
                  style: AppTextStyles.bodySmall.copyWith(
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildDuelTelemetryPanel(
    BuildContext context,
    DuelState duel,
    EditorState editorState,
  ) {
    return NeoCard(
      padding: const EdgeInsets.all(16),
      borderRadius: AppDimensions.radiusMedium,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Live Match Feed', style: AppTextStyles.h3.copyWith(fontSize: 16)),
          const SizedBox(height: 12),

          _buildFeedItem(
            time: 'Just now',
            text: 'AdityaRaj executed public test suite (2/2 passed).',
            isYou: true,
          ),
          const SizedBox(height: 8),
          _buildFeedItem(
            time: '2m ago',
            text: 'CodeMaster submitted Solution.cpp (Score: 318).',
            isYou: false,
          ),
          const SizedBox(height: 8),
          _buildFeedItem(
            time: '5m ago',
            text: 'AdityaRaj opened Problem: Two Sum.',
            isYou: true,
          ),
          const SizedBox(height: 16),

          const Divider(),
          const SizedBox(height: 12),
          Text('Test Case Progress', style: AppTextStyles.h4.copyWith(fontSize: 14)),
          const SizedBox(height: 8),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  'AdityaRaj (You):',
                  style: AppTextStyles.bodySmall,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: 8),
              Text('${duel.player1.testCasesPassed}/5 Tests Passed', style: AppTextStyles.button.copyWith(color: AppColors.green)),
            ],
          ),
          const SizedBox(height: 6),
          LinearProgressIndicator(
            value: duel.player1.testCasesPassed / 5.0,
            backgroundColor: Colors.grey.shade300,
            color: AppColors.green,
            minHeight: 8,
            borderRadius: BorderRadius.circular(4),
          ),
          const SizedBox(height: 12),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  'CodeMaster:',
                  style: AppTextStyles.bodySmall,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: 8),
              Text('${duel.player2.testCasesPassed}/5 Tests Passed', style: AppTextStyles.button.copyWith(color: AppColors.purple)),
            ],
          ),
          const SizedBox(height: 6),
          LinearProgressIndicator(
            value: duel.player2.testCasesPassed / 5.0,
            backgroundColor: Colors.grey.shade300,
            color: AppColors.purple,
            minHeight: 8,
            borderRadius: BorderRadius.circular(4),
          ),
        ],
      ),
    );
  }

  Widget _buildFeedItem({
    required String time,
    required String text,
    required bool isYou,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 8,
          height: 8,
          margin: const EdgeInsets.only(top: 5),
          decoration: BoxDecoration(
            color: isYou ? AppColors.green : AppColors.purple,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(text, style: AppTextStyles.bodySmall.copyWith(fontSize: 11)),
              Text(time, style: AppTextStyles.bodySmall.copyWith(fontSize: 10, color: AppColors.textMuted)),
            ],
          ),
        ),
      ],
    );
  }
}
