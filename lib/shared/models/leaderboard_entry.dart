class LeaderboardEntry {
  final int rank;
  final String username;
  final String fullName;
  final String avatarLetter;
  final int rating;
  final int streak;
  final int problemsSolved;
  final int wins;
  final double winRate;
  final String college;
  final bool isCurrentUser;
  final bool isOnline;

  const LeaderboardEntry({
    required this.rank,
    required this.username,
    required this.fullName,
    required this.avatarLetter,
    required this.rating,
    required this.streak,
    required this.problemsSolved,
    this.wins = 50,
    this.winRate = 75.0,
    this.college = 'IIT Delhi',
    this.isCurrentUser = false,
    this.isOnline = true,
  });
}
