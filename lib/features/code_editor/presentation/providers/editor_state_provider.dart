import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../shared/data/mock_data.dart';
import '../../../../shared/models/problem_model.dart';
import '../../../../shared/models/submission_model.dart';
import '../../domain/editor_language.dart';

enum EditorBottomTab {
  testCases,
  output,
  customInput,
  submissions,
}

enum ExecutionStatus {
  idle,
  running,
  allPassed,
  wrongAnswer,
  runtimeError,
}

class EditorState {
  final ProblemModel currentProblem;
  final EditorLanguage selectedLanguage;
  final Map<String, String> codeDraftsByLanguage;
  final EditorBottomTab selectedBottomTab;
  final ExecutionStatus executionStatus;
  final int runtimeMs;
  final int memoryMb;
  final String consoleOutput;
  final String customInput;
  final int selectedTestCaseIndex;
  final List<SubmissionModel> recentSubmissions;
  final bool isFullscreen;

  const EditorState({
    required this.currentProblem,
    required this.selectedLanguage,
    required this.codeDraftsByLanguage,
    this.selectedBottomTab = EditorBottomTab.testCases,
    this.executionStatus = ExecutionStatus.allPassed,
    this.runtimeMs = 45,
    this.memoryMb = 42,
    this.consoleOutput = 'Compiled successfully.\nRunning against public test suite...\nTest Case 1: PASSED (Expected [0, 1], Got [0, 1])\nTest Case 2: PASSED (Expected [1, 2], Got [1, 2])\n\nAll 2 public test cases passed.',
    this.customInput = 'nums = [2, 7, 11, 15]\ntarget = 9',
    this.selectedTestCaseIndex = 0,
    this.recentSubmissions = const [],
    this.isFullscreen = false,
  });

  String get currentCode {
    return codeDraftsByLanguage[selectedLanguage.id] ??
        currentProblem.starterTemplates[selectedLanguage.name] ??
        selectedLanguage.defaultTemplate;
  }

  EditorState copyWith({
    ProblemModel? currentProblem,
    EditorLanguage? selectedLanguage,
    Map<String, String>? codeDraftsByLanguage,
    EditorBottomTab? selectedBottomTab,
    ExecutionStatus? executionStatus,
    int? runtimeMs,
    int? memoryMb,
    String? consoleOutput,
    String? customInput,
    int? selectedTestCaseIndex,
    List<SubmissionModel>? recentSubmissions,
    bool? isFullscreen,
  }) {
    return EditorState(
      currentProblem: currentProblem ?? this.currentProblem,
      selectedLanguage: selectedLanguage ?? this.selectedLanguage,
      codeDraftsByLanguage: codeDraftsByLanguage ?? this.codeDraftsByLanguage,
      selectedBottomTab: selectedBottomTab ?? this.selectedBottomTab,
      executionStatus: executionStatus ?? this.executionStatus,
      runtimeMs: runtimeMs ?? this.runtimeMs,
      memoryMb: memoryMb ?? this.memoryMb,
      consoleOutput: consoleOutput ?? this.consoleOutput,
      customInput: customInput ?? this.customInput,
      selectedTestCaseIndex: selectedTestCaseIndex ?? this.selectedTestCaseIndex,
      recentSubmissions: recentSubmissions ?? this.recentSubmissions,
      isFullscreen: isFullscreen ?? this.isFullscreen,
    );
  }
}

class EditorNotifier extends Notifier<EditorState> {
  @override
  EditorState build() {
    return EditorState(
      currentProblem: MockData.problems.first,
      selectedLanguage: EditorLanguage.defaultLang, // Java
      codeDraftsByLanguage: {
        'java': EditorLanguage.defaultLang.defaultTemplate,
      },
      recentSubmissions: [
        SubmissionModel(
          id: 'sub_1',
          problemId: MockData.problems.first.id,
          problemTitle: MockData.problems.first.title,
          language: 'Java',
          status: SubmissionStatus.accepted,
          runtimeMs: 45,
          memoryMb: 42,
          submittedAt: DateTime.now().subtract(const Duration(minutes: 12)),
          passedTestCases: 5,
          totalTestCases: 5,
        ),
      ],
    );
  }

  void selectProblem(ProblemModel problem) {
    state = state.copyWith(currentProblem: problem);
  }

  void changeLanguage(EditorLanguage language) {
    final drafts = Map<String, String>.from(state.codeDraftsByLanguage);
    if (!drafts.containsKey(language.id)) {
      drafts[language.id] = state.currentProblem.starterTemplates[language.name] ?? language.defaultTemplate;
    }
    state = state.copyWith(
      selectedLanguage: language,
      codeDraftsByLanguage: drafts,
    );
  }

  void updateCode(String code) {
    final drafts = Map<String, String>.from(state.codeDraftsByLanguage);
    drafts[state.selectedLanguage.id] = code;
    state = state.copyWith(codeDraftsByLanguage: drafts);
  }

  void resetCode() {
    final drafts = Map<String, String>.from(state.codeDraftsByLanguage);
    drafts[state.selectedLanguage.id] =
        state.currentProblem.starterTemplates[state.selectedLanguage.name] ??
        state.selectedLanguage.defaultTemplate;
    state = state.copyWith(codeDraftsByLanguage: drafts);
  }

  void setBottomTab(EditorBottomTab tab) {
    state = state.copyWith(selectedBottomTab: tab);
  }

  void setSelectedTestCase(int index) {
    state = state.copyWith(selectedTestCaseIndex: index);
  }

  void setCustomInput(String input) {
    state = state.copyWith(customInput: input);
  }

  void toggleFullscreen() {
    state = state.copyWith(isFullscreen: !state.isFullscreen);
  }

  Future<void> runCode() async {
    state = state.copyWith(
      executionStatus: ExecutionStatus.running,
      selectedBottomTab: EditorBottomTab.output,
      consoleOutput: '⚡ Compiling and executing in Demo Sandbox (${state.selectedLanguage.name})...\nEvaluating public test cases...',
    );

    await Future.delayed(const Duration(milliseconds: 750));

    state = state.copyWith(
      executionStatus: ExecutionStatus.allPassed,
      runtimeMs: 45,
      memoryMb: 42,
      consoleOutput: '''[Demo Sandbox Execution]
Language: ${state.selectedLanguage.name}
Compilation: Success
Execution Time: 45ms | Memory Allocated: 42MB

Test Case 1: PASSED
  Input: nums = [2,7,11,15], target = 9
  Expected: [0, 1]
  Output:   [0, 1]

Test Case 2: PASSED
  Input: nums = [3,2,4], target = 6
  Expected: [1, 2]
  Output:   [1, 2]

✔ All public test cases passed successfully!''',
    );
  }

  Future<void> submitSolution() async {
    state = state.copyWith(
      executionStatus: ExecutionStatus.running,
      selectedBottomTab: EditorBottomTab.output,
      consoleOutput: '🚀 Submitting solution to Judge Engine...\nEvaluating hidden & performance test cases (5/5)...',
    );

    await Future.delayed(const Duration(milliseconds: 1000));

    final newSubmission = SubmissionModel(
      id: 'sub_${DateTime.now().millisecondsSinceEpoch}',
      problemId: state.currentProblem.id,
      problemTitle: state.currentProblem.title,
      language: state.selectedLanguage.name,
      status: SubmissionStatus.accepted,
      runtimeMs: 45,
      memoryMb: 42,
      submittedAt: DateTime.now(),
      passedTestCases: 5,
      totalTestCases: 5,
    );

    state = state.copyWith(
      executionStatus: ExecutionStatus.allPassed,
      runtimeMs: 45,
      memoryMb: 42,
      recentSubmissions: [newSubmission, ...state.recentSubmissions],
      consoleOutput: '''[JUDGE VERDICT: ACCEPTED]
Status: Accepted (100/100 Points)
Test Cases Passed: 5 / 5 (including hidden test cases)
Runtime: 45ms (Language Calibration applied)
Memory: 42MB
Tie-Break Timestamp: ${DateTime.now().toIso8601String()}

Congratulations! Your solution has been accepted and recorded on the live contest leaderboard.''',
    );
  }
}

final editorProvider = NotifierProvider<EditorNotifier, EditorState>(EditorNotifier.new);
