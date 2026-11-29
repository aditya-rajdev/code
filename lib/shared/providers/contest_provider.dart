import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/mock_data.dart';
import '../models/contest_model.dart';

enum ContestCategoryFilter {
  all,
  live,
  upcoming,
  ongoing,
  past,
}

class ContestFilterState {
  final ContestCategoryFilter category;
  final String searchQuery;
  final ContestType? typeFilter;

  const ContestFilterState({
    this.category = ContestCategoryFilter.all,
    this.searchQuery = '',
    this.typeFilter,
  });

  ContestFilterState copyWith({
    ContestCategoryFilter? category,
    String? searchQuery,
    ContestType? typeFilter,
    bool clearTypeFilter = false,
  }) {
    return ContestFilterState(
      category: category ?? this.category,
      searchQuery: searchQuery ?? this.searchQuery,
      typeFilter: clearTypeFilter ? null : (typeFilter ?? this.typeFilter),
    );
  }
}

class ContestNotifier extends Notifier<List<ContestModel>> {
  @override
  List<ContestModel> build() => MockData.contests;

  void toggleRegistration(String contestId) {
    state = state.map((c) {
      if (c.id == contestId) {
        final newStatus = !c.isRegistered;
        return c.copyWith(
          isRegistered: newStatus,
          participantsCount: newStatus ? c.participantsCount + 1 : c.participantsCount - 1,
        );
      }
      return c;
    }).toList();
  }

  void addContest(ContestModel newContest) {
    state = [newContest, ...state];
  }
}

class ContestFilterNotifier extends Notifier<ContestFilterState> {
  @override
  ContestFilterState build() => const ContestFilterState();

  void updateFilter(ContestFilterState newFilter) {
    state = newFilter;
  }

  void setCategory(ContestCategoryFilter category) {
    state = state.copyWith(category: category);
  }

  void setSearchQuery(String query) {
    state = state.copyWith(searchQuery: query);
  }

  void setTypeFilter(ContestType? type) {
    if (type == null) {
      state = state.copyWith(clearTypeFilter: true);
    } else {
      state = state.copyWith(typeFilter: type);
    }
  }
}

final contestListProvider = NotifierProvider<ContestNotifier, List<ContestModel>>(ContestNotifier.new);

final contestFilterProvider = NotifierProvider<ContestFilterNotifier, ContestFilterState>(ContestFilterNotifier.new);

final filteredContestsProvider = Provider<List<ContestModel>>((ref) {
  final contests = ref.watch(contestListProvider);
  final filter = ref.watch(contestFilterProvider);

  return contests.where((contest) {
    // Search filter
    if (filter.searchQuery.isNotEmpty) {
      final query = filter.searchQuery.toLowerCase();
      final matchesTitle = contest.title.toLowerCase().contains(query);
      final matchesOrganizer = contest.organizer.toLowerCase().contains(query);
      if (!matchesTitle && !matchesOrganizer) return false;
    }

    // Type filter
    if (filter.typeFilter != null && contest.type != filter.typeFilter) {
      return false;
    }

    // Category filter
    switch (filter.category) {
      case ContestCategoryFilter.all:
        return true;
      case ContestCategoryFilter.live:
        return contest.status == ContestStatus.live;
      case ContestCategoryFilter.upcoming:
        return contest.status == ContestStatus.upcoming;
      case ContestCategoryFilter.ongoing:
        return contest.status == ContestStatus.live;
      case ContestCategoryFilter.past:
        return contest.status == ContestStatus.completed;
    }
  }).toList();
});
