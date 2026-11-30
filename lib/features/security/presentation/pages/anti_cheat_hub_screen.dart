import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../app/router/route_names.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_dimensions.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../../../../core/widgets/neo_badge.dart';
import '../../../../core/widgets/neo_button.dart';
import '../../../../core/widgets/neo_card.dart';
import '../../../../shared/layout/app_layout.dart';
import '../../../../shared/providers/security_provider.dart';

class AntiCheatHubScreen extends ConsumerWidget {
  const AntiCheatHubScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final security = ref.watch(securityProvider);
    final securityNotifier = ref.read(securityProvider.notifier);

    return AppLayout(
      title: 'Anti-Cheat & Contest Integrity Center',
      currentRoute: RouteNames.security,
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Top Proctoring Status Banner
            NeoCard(
              backgroundColor: const Color(0xFFFFF3E0),
              padding: const EdgeInsets.all(18),
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final isMobile = constraints.maxWidth < 640;

                  final headerInfo = Row(
                    children: [
                      Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: AppColors.orange,
                          borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
                          border: Border.all(color: AppColors.border, width: 2),
                        ),
                        child: const Icon(Icons.shield_rounded, size: 26, color: Colors.white),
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
                                Text('CodeArena Proctoring Guard 🛡️', style: AppTextStyles.h2.copyWith(fontSize: 18)),
                                NeoBadge(
                                  text: security.enableProctoring ? 'ACTIVE' : 'STANDBY',
                                  backgroundColor: security.enableProctoring ? AppColors.green : Colors.grey,
                                  textColor: Colors.white,
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Monitors focus changes, tab switches, and fullscreen integrity during rated competitions.',
                              style: AppTextStyles.bodySmall,
                            ),
                          ],
                        ),
                      ),
                    ],
                  );

                  if (isMobile) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        headerInfo,
                        const SizedBox(height: 14),
                        NeoButton(
                          text: security.isFullscreen ? 'Exit Fullscreen' : 'Enter Fullscreen Mode',
                          variant: NeoButtonVariant.primary,
                          height: 40,
                          isFullWidth: true,
                          onPressed: () => securityNotifier.toggleFullscreen(),
                        ),
                      ],
                    );
                  }

                  return Row(
                    children: [
                      Expanded(child: headerInfo),
                      const SizedBox(width: 14),
                      NeoButton(
                        text: security.isFullscreen ? 'Exit Fullscreen' : 'Enter Fullscreen Mode',
                        variant: NeoButtonVariant.primary,
                        height: 40,
                        onPressed: () => securityNotifier.toggleFullscreen(),
                      ),
                    ],
                  );
                },
              ),
            ),
            const SizedBox(height: 16),

            // Honest Technical Limitations Notice (Section 14 requirement)
            NeoCard(
              backgroundColor: const Color(0xFFF7F7F0),
              padding: const EdgeInsets.all(16),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.info_outline_rounded, color: AppColors.blue, size: 22),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Security Architecture & Realistic Browser Safeguards', style: AppTextStyles.h4.copyWith(fontSize: 14)),
                        const SizedBox(height: 4),
                        Text(
                          'Web sandbox limitations: A web browser cannot inspect operating system hardware or block external secondary monitors. CodeArena enforces best-effort client-side heuristics: window blur events, clipboard copy interception, and server-side submission timeline verification.',
                          style: AppTextStyles.bodySmall.copyWith(height: 1.4),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Simulator Controls and Metrics
            LayoutBuilder(
              builder: (context, constraints) {
                final isNarrow = constraints.maxWidth < 540;

                final card1 = NeoCard(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Tab Blur / Focus Loss', style: AppTextStyles.h4),
                      const SizedBox(height: 4),
                      Text('${security.focusLossCount} Events Recorded', style: AppTextStyles.h2.copyWith(fontSize: 20, color: AppColors.red)),
                      const SizedBox(height: 10),
                      NeoButton(
                        text: 'Simulate Blur Event',
                        variant: NeoButtonVariant.light,
                        height: 34,
                        isFullWidth: isNarrow,
                        onPressed: () => securityNotifier.recordFocusLoss(),
                      ),
                    ],
                  ),
                );

                final card2 = NeoCard(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Clipboard Protection', style: AppTextStyles.h4),
                      const SizedBox(height: 4),
                      Text('Copy Interception Active', style: AppTextStyles.h3.copyWith(fontSize: 17, color: AppColors.green)),
                      const SizedBox(height: 10),
                      NeoButton(
                        text: 'Simulate Copy Attempt',
                        variant: NeoButtonVariant.light,
                        height: 34,
                        isFullWidth: isNarrow,
                        onPressed: () => securityNotifier.recordCopyAttempt(),
                      ),
                    ],
                  ),
                );

                if (isNarrow) {
                  return Column(
                    children: [
                      card1,
                      const SizedBox(height: 14),
                      card2,
                    ],
                  );
                }

                return Row(
                  children: [
                    Expanded(child: card1),
                    const SizedBox(width: 14),
                    Expanded(child: card2),
                  ],
                );
              },
            ),
            const SizedBox(height: 16),

            // Event Audit Log
            NeoCard(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          'Proctoring Audit Log (Authoritative)',
                          style: AppTextStyles.h3.copyWith(fontSize: 16),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const SizedBox(width: 8),
                      NeoBadge(text: '${security.eventLog.length} EVENTS', backgroundColor: AppColors.yellow),
                    ],
                  ),
                  const SizedBox(height: 14),

                  ...security.eventLog.map((event) {
                    return Container(
                      margin: const EdgeInsets.only(bottom: 8),
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                      decoration: BoxDecoration(
                        color: event.isViolation ? const Color(0xFFFFEBEE) : const Color(0xFFF9F9F4),
                        borderRadius: BorderRadius.circular(AppDimensions.radiusSmall),
                        border: Border.all(
                          color: event.isViolation ? AppColors.red : AppColors.border,
                          width: 1.5,
                        ),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            event.isViolation ? Icons.warning_amber_rounded : Icons.check_circle_outline_rounded,
                            color: event.isViolation ? AppColors.red : AppColors.green,
                            size: 20,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Wrap(
                                  spacing: 8,
                                  runSpacing: 2,
                                  children: [
                                    Text(
                                      event.eventType,
                                      style: AppTextStyles.code.copyWith(fontSize: 12, fontWeight: FontWeight.bold),
                                    ),
                                    Text(
                                      '${event.timestamp.hour.toString().padLeft(2, '0')}:${event.timestamp.minute.toString().padLeft(2, '0')}:${event.timestamp.second.toString().padLeft(2, '0')}',
                                      style: AppTextStyles.bodySmall.copyWith(fontSize: 10, color: AppColors.textMuted),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 2),
                                Text(event.description, style: AppTextStyles.bodySmall),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  }),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
