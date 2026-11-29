class DuelPlayer {
  final String username;
  final String avatarLetter;
  final int score;
  final int rating;
  final bool isYou;
  final bool hasSubmitted;
  final int testCasesPassed;
  final int totalTestCases;

  const DuelPlayer({
    required this.username,
    required this.avatarLetter,
    required this.score,
    required this.rating,
    this.isYou = false,
    this.hasSubmitted = false,
    this.testCasesPassed = 0,
    this.totalTestCases = 5,
  });

  DuelPlayer copyWith({
    String? username,
    String? avatarLetter,
    int? score,
    int? rating,
    bool? isYou,
    bool? hasSubmitted,
    int? testCasesPassed,
    int? totalTestCases,
  }) {
    return DuelPlayer(
      username: username ?? this.username,
      avatarLetter: avatarLetter ?? this.avatarLetter,
      score: score ?? this.score,
      rating: rating ?? this.rating,
      isYou: isYou ?? this.isYou,
      hasSubmitted: hasSubmitted ?? this.hasSubmitted,
      testCasesPassed: testCasesPassed ?? this.testCasesPassed,
      totalTestCases: totalTestCases ?? this.totalTestCases,
    );
  }
}

class SquadTeam {
  final String teamName;
  final String tag;
  final int totalScore;
  final List<DuelPlayer> players;

  const SquadTeam({
    required this.teamName,
    required this.tag,
    required this.totalScore,
    required this.players,
  });

  SquadTeam copyWith({
    String? teamName,
    String? tag,
    int? totalScore,
    List<DuelPlayer>? players,
  }) {
    return SquadTeam(
      teamName: teamName ?? this.teamName,
      tag: tag ?? this.tag,
      totalScore: totalScore ?? this.totalScore,
      players: players ?? this.players,
    );
  }
}

class GroupParticipant {
  final int rank;
  final String username;
  final String avatarLetter;
  final int score;
  final int problemsSolved;
  final String lastSubmissionTime;
  final bool isYou;

  const GroupParticipant({
    required this.rank,
    required this.username,
    required this.avatarLetter,
    required this.score,
    required this.problemsSolved,
    required this.lastSubmissionTime,
    this.isYou = false,
  });
}
