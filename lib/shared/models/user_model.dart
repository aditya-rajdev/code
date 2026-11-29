class UserModel {
  final String id;
  final String username;
  final String fullName;
  final String email;
  final String avatarLetter;
  final int rating;
  final String globalRank; // e.g. "Top 5%" or "#142"
  final int streak;
  final int longestStreak;
  final int totalActiveDays;
  final int problemsSolved;
  final int contestsParticipated;
  final int wins;
  final double winRate;
  final String college;
  final String department;
  final int semester;
  final String preferredLanguage;
  final bool isOnline;
  final String bio;

  const UserModel({
    required this.id,
    required this.username,
    required this.fullName,
    required this.email,
    required this.avatarLetter,
    required this.rating,
    required this.globalRank,
    required this.streak,
    this.longestStreak = 24,
    this.totalActiveDays = 87,
    required this.problemsSolved,
    required this.contestsParticipated,
    this.wins = 38,
    this.winRate = 72.5,
    this.college = 'IIT Delhi',
    this.department = 'Computer Science & Engineering',
    this.semester = 5,
    this.preferredLanguage = 'Java',
    this.isOnline = true,
    this.bio = 'Competitive programmer | Algorithm enthusiast | CodeArena challenger',
  });

  UserModel copyWith({
    String? id,
    String? username,
    String? fullName,
    String? email,
    String? avatarLetter,
    int? rating,
    String? globalRank,
    int? streak,
    int? longestStreak,
    int? totalActiveDays,
    int? problemsSolved,
    int? contestsParticipated,
    int? wins,
    double? winRate,
    String? college,
    String? department,
    int? semester,
    String? preferredLanguage,
    bool? isOnline,
    String? bio,
  }) {
    return UserModel(
      id: id ?? this.id,
      username: username ?? this.username,
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      avatarLetter: avatarLetter ?? this.avatarLetter,
      rating: rating ?? this.rating,
      globalRank: globalRank ?? this.globalRank,
      streak: streak ?? this.streak,
      longestStreak: longestStreak ?? this.longestStreak,
      totalActiveDays: totalActiveDays ?? this.totalActiveDays,
      problemsSolved: problemsSolved ?? this.problemsSolved,
      contestsParticipated: contestsParticipated ?? this.contestsParticipated,
      wins: wins ?? this.wins,
      winRate: winRate ?? this.winRate,
      college: college ?? this.college,
      department: department ?? this.department,
      semester: semester ?? this.semester,
      preferredLanguage: preferredLanguage ?? this.preferredLanguage,
      isOnline: isOnline ?? this.isOnline,
      bio: bio ?? this.bio,
    );
  }
}
