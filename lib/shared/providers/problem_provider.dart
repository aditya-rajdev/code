import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/mock_data.dart';
import '../models/problem_model.dart';

class ProblemFilterState {
  final String searchQuery;
  final ProblemDifficulty? difficulty;
  final String? selectedTag;
  final String? category;

  const ProblemFilterState({
    this.searchQuery = '',
    this.difficulty,
    this.selectedTag,
    this.category,
  });

  ProblemFilterState copyWith({
    String? searchQuery,
    ProblemDifficulty? difficulty,
    String? selectedTag,
    String? category,
    bool clearDifficulty = false,
    bool clearTag = false,
    bool clearCategory = false,
  }) {
    return ProblemFilterState(
      searchQuery: searchQuery ?? this.searchQuery,
      difficulty: clearDifficulty ? null : (difficulty ?? this.difficulty),
      selectedTag: clearTag ? null : (selectedTag ?? this.selectedTag),
      category: clearCategory ? null : (category ?? this.category),
    );
  }
}

class ProblemNotifier extends Notifier<List<ProblemModel>> {
  @override
  List<ProblemModel> build() => MockData.problems;

  void addCustomProblem(ProblemModel problem) {
    state = [problem, ...state];
  }

  void markSolved(String problemId) {
    state = state.map((p) {
      if (p.id == problemId) {
        return ProblemModel(
          id: p.id,
          code: p.code,
          title: p.title,
          difficulty: p.difficulty,
          tags: p.tags,
          description: p.description,
          inputFormat: p.inputFormat,
          outputFormat: p.outputFormat,
          constraints: p.constraints,
          sampleTestCases: p.sampleTestCases,
          hiddenTestCases: p.hiddenTestCases,
          timeLimitMs: p.timeLimitMs,
          memoryLimitMb: p.memoryLimitMb,
          points: p.points,
          isSolved: true,
          acceptanceRate: p.acceptanceRate,
          starterTemplates: p.starterTemplates,
        );
      }
      return p;
    }).toList();
  }
}

class ProblemFilterNotifier extends Notifier<ProblemFilterState> {
  @override
  ProblemFilterState build() => const ProblemFilterState();

  void updateFilter(ProblemFilterState filter) {
    state = filter;
  }

  void setSearchQuery(String query) {
    state = state.copyWith(searchQuery: query);
  }

  void setDifficulty(ProblemDifficulty? diff) {
    if (diff == null) {
      state = state.copyWith(clearDifficulty: true);
    } else {
      state = state.copyWith(difficulty: diff);
    }
  }

  void setSelectedTag(String? tag) {
    if (tag == null) {
      state = state.copyWith(clearTag: true);
    } else {
      state = state.copyWith(selectedTag: tag);
    }
  }

  void setCategory(String? category) {
    if (category == null || category.isEmpty) {
      state = state.copyWith(clearCategory: true);
    } else {
      state = state.copyWith(category: category);
    }
  }
}

final problemListProvider = NotifierProvider<ProblemNotifier, List<ProblemModel>>(ProblemNotifier.new);

final problemFilterProvider = NotifierProvider<ProblemFilterNotifier, ProblemFilterState>(ProblemFilterNotifier.new);

final filteredProblemsProvider = Provider<List<ProblemModel>>((ref) {
  final problems = ref.watch(problemListProvider);
  final filter = ref.watch(problemFilterProvider);

  return problems.where((p) {
    if (filter.searchQuery.isNotEmpty) {
      final query = filter.searchQuery.toLowerCase();
      final matchTitle = p.title.toLowerCase().contains(query);
      final matchDesc = p.description.toLowerCase().contains(query);
      if (!matchTitle && !matchDesc) return false;
    }

    if (filter.difficulty != null && p.difficulty != filter.difficulty) {
      return false;
    }

    if (filter.selectedTag != null && !p.tags.contains(filter.selectedTag)) {
      return false;
    }

    if (filter.category != null && filter.category!.isNotEmpty) {
      final cat = filter.category!.toUpperCase();
      final matchTag = p.tags.any((t) => t.toUpperCase() == cat);
      if (!matchTag) return false;
    }

    return true;
  }).toList();
});
