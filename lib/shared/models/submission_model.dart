enum SubmissionStatus {
  accepted,
  wrongAnswer,
  timeLimitExceeded,
  compilationError,
  runtimeError,
  evaluating,
}

class SubmissionModel {
  final String id;
  final String problemId;
  final String problemTitle;
  final String language;
  final SubmissionStatus status;
  final int runtimeMs;
  final int memoryMb;
  final DateTime submittedAt;
  final int passedTestCases;
  final int totalTestCases;
  final String? errorMessage;

  const SubmissionModel({
    required this.id,
    required this.problemId,
    required this.problemTitle,
    required this.language,
    required this.status,
    required this.runtimeMs,
    required this.memoryMb,
    required this.submittedAt,
    required this.passedTestCases,
    required this.totalTestCases,
    this.errorMessage,
  });

  String get statusText {
    switch (status) {
      case SubmissionStatus.accepted:
        return 'Accepted';
      case SubmissionStatus.wrongAnswer:
        return 'Wrong Answer';
      case SubmissionStatus.timeLimitExceeded:
        return 'Time Limit Exceeded';
      case SubmissionStatus.compilationError:
        return 'Compilation Error';
      case SubmissionStatus.runtimeError:
        return 'Runtime Error';
      case SubmissionStatus.evaluating:
        return 'Evaluating...';
    }
  }
}
