enum ContestType {
  global,
  college,
  duel1v1,
  squad2v2,
  group,
  privateRoom,
}

enum ContestStatus {
  live,
  upcoming,
  completed,
}

class ContestModel {
  final String id;
  final String title;
  final String organizer;
  final ContestType type;
  final ContestStatus status;
  final DateTime startTime;
  final int durationMinutes;
  final int participantsCount;
  final int questionsCount;
  final String difficulty;
  final bool isRegistered;
  final String timeToStartFormatted; // e.g. "Starts in 2d 14h" or "LIVE"
  final String description;
  final String rules;
  final String eligibility;
  final String scoringSystem;
  final List<String> supportedLanguages;

  const ContestModel({
    required this.id,
    required this.title,
    required this.organizer,
    required this.type,
    required this.status,
    required this.startTime,
    required this.durationMinutes,
    required this.participantsCount,
    required this.questionsCount,
    this.difficulty = 'Medium',
    this.isRegistered = false,
    required this.timeToStartFormatted,
    this.description = 'Participate in this contest to test your data structures and algorithm problem-solving abilities against competitive coders worldwide.',
    this.rules = '1. Predefined points per problem based on passed test cases.\n2. Submissions evaluated against uniform test suites.\n3. Tie-breaker decided strictly by earliest server-recorded accepted submission timestamp.\n4. Language execution times are calibrated; raw compilation speed is never used for scoring.\n5. Fullscreen proctoring mode enabled.',
    this.eligibility = 'Open to all registered CodeArena members.',
    this.scoringSystem = 'Language-Agnostic Fairness Model: 100 points per problem scaled by test cases passed. Equal weight across all supported programming languages.',
    this.supportedLanguages = const ['C++', 'Java', 'Python', 'Go', 'Rust', 'JavaScript', 'TypeScript', 'C#', 'Kotlin', 'Dart'],
  });

  ContestModel copyWith({
    String? id,
    String? title,
    String? organizer,
    ContestType? type,
    ContestStatus? status,
    DateTime? startTime,
    int? durationMinutes,
    int? participantsCount,
    int? questionsCount,
    String? difficulty,
    bool? isRegistered,
    String? timeToStartFormatted,
    String? description,
    String? rules,
    String? eligibility,
    String? scoringSystem,
    List<String>? supportedLanguages,
  }) {
    return ContestModel(
      id: id ?? this.id,
      title: title ?? this.title,
      organizer: organizer ?? this.organizer,
      type: type ?? this.type,
      status: status ?? this.status,
      startTime: startTime ?? this.startTime,
      durationMinutes: durationMinutes ?? this.durationMinutes,
      participantsCount: participantsCount ?? this.participantsCount,
      questionsCount: questionsCount ?? this.questionsCount,
      difficulty: difficulty ?? this.difficulty,
      isRegistered: isRegistered ?? this.isRegistered,
      timeToStartFormatted: timeToStartFormatted ?? this.timeToStartFormatted,
      description: description ?? this.description,
      rules: rules ?? this.rules,
      eligibility: eligibility ?? this.eligibility,
      scoringSystem: scoringSystem ?? this.scoringSystem,
      supportedLanguages: supportedLanguages ?? this.supportedLanguages,
    );
  }
}
