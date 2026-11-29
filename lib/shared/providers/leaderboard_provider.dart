import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/mock_data.dart';
import '../models/leaderboard_entry.dart';

enum LeaderboardTab {
  global,
  college,
  friends,
}

enum LeaderboardTimeframe {
  allTime,
  monthly,
  weekly,
  daily,
}

class LeaderboardState {
  final LeaderboardTab activeTab;
  final LeaderboardTimeframe timeframe;
  final String searchQuery;

  const LeaderboardState({
    this.activeTab = LeaderboardTab.global,
    this.timeframe = LeaderboardTimeframe.allTime,
    this.searchQuery = '',
  });

  LeaderboardState copyWith({
    LeaderboardTab? activeTab,
    LeaderboardTimeframe? timeframe,
    String? searchQuery,
  }) {
    return LeaderboardState(
      activeTab: activeTab ?? this.activeTab,
      timeframe: timeframe ?? this.timeframe,
      searchQuery: searchQuery ?? this.searchQuery,
    );
  }
}

class LeaderboardNotifier extends Notifier<LeaderboardState> {
  @override
  LeaderboardState build() => const LeaderboardState();

  void setTab(LeaderboardTab tab) {
    state = state.copyWith(activeTab: tab);
  }

  void setTimeframe(LeaderboardTimeframe tf) {
    state = state.copyWith(timeframe: tf);
  }

  void setSearchQuery(String query) {
    state = state.copyWith(searchQuery: query);
  }
}

final leaderboardStateProvider = NotifierProvider<LeaderboardNotifier, LeaderboardState>(LeaderboardNotifier.new);

final currentLeaderboardEntriesProvider = Provider<List<LeaderboardEntry>>((ref) {
  final lbState = ref.watch(leaderboardStateProvider);

  List<LeaderboardEntry> baseList;
  switch (lbState.activeTab) {
    case LeaderboardTab.global:
      baseList = MockData.globalLeaderboard;
      break;
    case LeaderboardTab.college:
      baseList = MockData.collegeLeaderboard;
      break;
    case LeaderboardTab.friends:
      baseList = MockData.friendsLeaderboard;
      break;
  }

  if (lbState.searchQuery.isNotEmpty) {
    final q = lbState.searchQuery.toLowerCase();
    return baseList.where((e) => e.username.toLowerCase().contains(q) || e.college.toLowerCase().contains(q)).toList();
  }

  return baseList;
});
