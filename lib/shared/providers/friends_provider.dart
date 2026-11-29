import 'package:flutter_riverpod/flutter_riverpod.dart';

class FriendModel {
  final String id;
  final String username;
  final String fullName;
  final String avatarLetter;
  final int rating;
  final int streak;
  final bool isOnline;
  final String status;
  final int wins;
  final int problemsSolved;

  const FriendModel({
    required this.id,
    required this.username,
    required this.fullName,
    required this.avatarLetter,
    required this.rating,
    required this.streak,
    this.isOnline = true,
    this.status = 'Solving Dynamic Programming',
    this.wins = 45,
    this.problemsSolved = 380,
  });
}

class FriendsNotifier extends Notifier<List<FriendModel>> {
  @override
  List<FriendModel> build() {
    return const [
      FriendModel(
        id: 'f1',
        username: 'CodeMaster',
        fullName: 'Alexandre Dubois',
        avatarLetter: 'C',
        rating: 2900,
        streak: 52,
        isOnline: true,
        status: 'In 1v1 Matchmaking',
      ),
      FriendModel(
        id: 'f2',
        username: 'DevRush',
        fullName: 'Elena Rostova',
        avatarLetter: 'D',
        rating: 2795,
        streak: 47,
        isOnline: true,
        status: 'Online • In IDE',
      ),
      FriendModel(
        id: 'f3',
        username: 'ByteWizard',
        fullName: 'Vikram Mehta',
        avatarLetter: 'B',
        rating: 2380,
        streak: 29,
        isOnline: true,
        status: 'Browsing Contests',
      ),
      FriendModel(
        id: 'f4',
        username: 'HackLegend',
        fullName: 'Marcus Vance',
        avatarLetter: 'H',
        rating: 2530,
        streak: 38,
        isOnline: false,
        status: 'Offline (2h ago)',
      ),
      FriendModel(
        id: 'f5',
        username: 'AryaCoder',
        fullName: 'Arya Sharma',
        avatarLetter: 'A',
        rating: 2650,
        streak: 41,
        isOnline: true,
        status: 'Practicing Graph Algorithms',
      ),
    ];
  }

  void addFriend(FriendModel friend) {
    state = [...state, friend];
  }

  void removeFriend(String id) {
    state = state.where((f) => f.id != id).toList();
  }
}

final friendsProvider = NotifierProvider<FriendsNotifier, List<FriendModel>>(FriendsNotifier.new);
