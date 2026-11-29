import 'package:flutter_riverpod/flutter_riverpod.dart';

class SecurityEvent {
  final String eventType;
  final String description;
  final DateTime timestamp;
  final bool isViolation;

  const SecurityEvent({
    required this.eventType,
    required this.description,
    required this.timestamp,
    this.isViolation = false,
  });
}

class SecuritySettingsState {
  final bool isFullscreen;
  final bool enableProctoring;
  final bool disableScreenshotWarning;
  final bool disableCopyWarning;
  final bool hideQuestionOnBlur;
  final int focusLossCount;
  final List<SecurityEvent> eventLog;

  const SecuritySettingsState({
    this.isFullscreen = false,
    this.enableProctoring = true,
    this.disableScreenshotWarning = true,
    this.disableCopyWarning = true,
    this.hideQuestionOnBlur = false,
    this.focusLossCount = 0,
    this.eventLog = const [],
  });

  SecuritySettingsState copyWith({
    bool? isFullscreen,
    bool? enableProctoring,
    bool? disableScreenshotWarning,
    bool? disableCopyWarning,
    bool? hideQuestionOnBlur,
    int? focusLossCount,
    List<SecurityEvent>? eventLog,
  }) {
    return SecuritySettingsState(
      isFullscreen: isFullscreen ?? this.isFullscreen,
      enableProctoring: enableProctoring ?? this.enableProctoring,
      disableScreenshotWarning: disableScreenshotWarning ?? this.disableScreenshotWarning,
      disableCopyWarning: disableCopyWarning ?? this.disableCopyWarning,
      hideQuestionOnBlur: hideQuestionOnBlur ?? this.hideQuestionOnBlur,
      focusLossCount: focusLossCount ?? this.focusLossCount,
      eventLog: eventLog ?? this.eventLog,
    );
  }
}

class SecurityNotifier extends Notifier<SecuritySettingsState> {
  @override
  SecuritySettingsState build() {
    return SecuritySettingsState(
      eventLog: [
        SecurityEvent(
          eventType: 'SESSION_START',
          description: 'Anti-Cheat Proctoring Session initialized.',
          timestamp: DateTime.now().subtract(const Duration(minutes: 25)),
        ),
      ],
    );
  }

  void toggleFullscreen() {
    final next = !state.isFullscreen;
    final event = SecurityEvent(
      eventType: next ? 'FULLSCREEN_ENTER' : 'FULLSCREEN_EXIT',
      description: next ? 'Entered fullscreen proctoring mode.' : 'Exited fullscreen mode.',
      timestamp: DateTime.now(),
      isViolation: !next,
    );
    state = state.copyWith(
      isFullscreen: next,
      eventLog: [event, ...state.eventLog],
    );
  }

  void recordFocusLoss() {
    final newCount = state.focusLossCount + 1;
    final event = SecurityEvent(
      eventType: 'WINDOW_BLUR',
      description: 'Tab switch / focus loss detected (Count: $newCount). Please keep CodeArena active.',
      timestamp: DateTime.now(),
      isViolation: true,
    );
    state = state.copyWith(
      focusLossCount: newCount,
      eventLog: [event, ...state.eventLog],
    );
  }

  void recordCopyAttempt() {
    final event = SecurityEvent(
      eventType: 'CLIPBOARD_ACCESS',
      description: 'Copy attempt intercepted by security policy.',
      timestamp: DateTime.now(),
      isViolation: true,
    );
    state = state.copyWith(
      eventLog: [event, ...state.eventLog],
    );
  }

  void updateSettings({
    bool? enableProctoring,
    bool? disableScreenshotWarning,
    bool? disableCopyWarning,
    bool? hideQuestionOnBlur,
  }) {
    state = state.copyWith(
      enableProctoring: enableProctoring,
      disableScreenshotWarning: disableScreenshotWarning,
      disableCopyWarning: disableCopyWarning,
      hideQuestionOnBlur: hideQuestionOnBlur,
    );
  }
}

final securityProvider = NotifierProvider<SecurityNotifier, SecuritySettingsState>(SecurityNotifier.new);
