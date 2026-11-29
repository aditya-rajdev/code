import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/competition_models.dart';

class DuelState {
  final DuelPlayer player1; // You
  final DuelPlayer player2; // Opponent
  final int remainingSeconds;
  final String roomCode;
  final bool isFinished;
  final String? winner;

  const DuelState({
    required this.player1,
    required this.player2,
    this.remainingSeconds = 765, // ~12m 45s matching reference image
    this.roomCode = 'DUEL-9421',
    this.isFinished = false,
    this.winner,
  });

  String get formattedTime {
    final m = (remainingSeconds ~/ 60).toString().padLeft(2, '0');
    final s = (remainingSeconds % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  DuelState copyWith({
    DuelPlayer? player1,
    DuelPlayer? player2,
    int? remainingSeconds,
    String? roomCode,
    bool? isFinished,
    String? winner,
  }) {
    return DuelState(
      player1: player1 ?? this.player1,
      player2: player2 ?? this.player2,
      remainingSeconds: remainingSeconds ?? this.remainingSeconds,
      roomCode: roomCode ?? this.roomCode,
      isFinished: isFinished ?? this.isFinished,
      winner: winner ?? this.winner,
    );
  }
}

class DuelNotifier extends Notifier<DuelState> {
  Timer? _timer;

  @override
  DuelState build() {
    ref.onDispose(() => _timer?.cancel());
    return const DuelState(
      player1: DuelPlayer(
        username: 'AdityaRaj',
        avatarLetter: 'A',
        score: 320,
        rating: 1247,
        isYou: true,
        testCasesPassed: 4,
        totalTestCases: 5,
      ),
      player2: DuelPlayer(
        username: 'CodeMaster',
        avatarLetter: 'C',
        score: 318,
        rating: 2900,
        isYou: false,
        testCasesPassed: 4,
        totalTestCases: 5,
      ),
    );
  }

  void submitPlayerScore(int additionalPoints) {
    final updatedPlayer1 = state.player1.copyWith(
      score: state.player1.score + additionalPoints,
      testCasesPassed: 5,
      hasSubmitted: true,
    );
    state = state.copyWith(
      player1: updatedPlayer1,
      isFinished: true,
      winner: 'AdityaRaj',
    );
  }
}

final duelProvider = NotifierProvider<DuelNotifier, DuelState>(DuelNotifier.new);

// 2v2 Squad State
class SquadState {
  final SquadTeam teamA;
  final SquadTeam teamB;
  final int remainingSeconds;
  final String roomCode;

  const SquadState({
    required this.teamA,
    required this.teamB,
    this.remainingSeconds = 1620, // 27 mins
    this.roomCode = 'SQUAD-7741',
  });

  String get formattedTime {
    final m = (remainingSeconds ~/ 60).toString().padLeft(2, '0');
    final s = (remainingSeconds % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }
}

class SquadNotifier extends Notifier<SquadState> {
  @override
  SquadState build() {
    return const SquadState(
      teamA: SquadTeam(
        teamName: 'Binary Beasts',
        tag: 'TEAM A',
        totalScore: 580,
        players: [
          DuelPlayer(username: 'AdityaRaj (You)', avatarLetter: 'A', score: 320, rating: 1247, isYou: true),
          DuelPlayer(username: 'ByteWizard', avatarLetter: 'B', score: 260, rating: 2380),
        ],
      ),
      teamB: SquadTeam(
        teamName: 'Cyber Titans',
        tag: 'TEAM B',
        totalScore: 565,
        players: [
          DuelPlayer(username: 'CodeMaster', avatarLetter: 'C', score: 315, rating: 2900),
          DuelPlayer(username: 'HackLegend', avatarLetter: 'H', score: 250, rating: 2530),
        ],
      ),
    );
  }
}

final squadProvider = NotifierProvider<SquadNotifier, SquadState>(SquadNotifier.new);

// Group Competition State
class GroupCompState {
  final String roomCode;
  final int maxParticipants;
  final int remainingSeconds;
  final List<GroupParticipant> participants;

  const GroupCompState({
    this.roomCode = 'GRP-9904',
    this.maxParticipants = 10,
    this.remainingSeconds = 2400, // 40 mins
    this.participants = const [
      GroupParticipant(rank: 1, username: 'AdityaRaj (You)', avatarLetter: 'A', score: 450, problemsSolved: 3, lastSubmissionTime: '12m ago', isYou: true),
      GroupParticipant(rank: 2, username: 'CodeMaster', avatarLetter: 'C', score: 420, problemsSolved: 3, lastSubmissionTime: '14m ago'),
      GroupParticipant(rank: 3, username: 'DevRush', avatarLetter: 'D', score: 380, problemsSolved: 2, lastSubmissionTime: '18m ago'),
      GroupParticipant(rank: 4, username: 'AryaCoder', avatarLetter: 'A', score: 350, problemsSolved: 2, lastSubmissionTime: '21m ago'),
      GroupParticipant(rank: 5, username: 'HackLegend', avatarLetter: 'H', score: 310, problemsSolved: 2, lastSubmissionTime: '24m ago'),
      GroupParticipant(rank: 6, username: 'SyntaxQueen', avatarLetter: 'S', score: 290, problemsSolved: 2, lastSubmissionTime: '27m ago'),
      GroupParticipant(rank: 7, username: 'ByteWizard', avatarLetter: 'B', score: 240, problemsSolved: 1, lastSubmissionTime: '30m ago'),
      GroupParticipant(rank: 8, username: 'AlgoNinja', avatarLetter: 'N', score: 200, problemsSolved: 1, lastSubmissionTime: '33m ago'),
      GroupParticipant(rank: 9, username: 'PixelDev', avatarLetter: 'P', score: 180, problemsSolved: 1, lastSubmissionTime: '35m ago'),
      GroupParticipant(rank: 10, username: 'TurboCoder', avatarLetter: 'T', score: 120, problemsSolved: 1, lastSubmissionTime: '38m ago'),
    ],
  });

  String get formattedTime {
    final m = (remainingSeconds ~/ 60).toString().padLeft(2, '0');
    final s = (remainingSeconds % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }
}

class GroupCompNotifier extends Notifier<GroupCompState> {
  @override
  GroupCompState build() => const GroupCompState();
}

final groupCompProvider = NotifierProvider<GroupCompNotifier, GroupCompState>(GroupCompNotifier.new);
