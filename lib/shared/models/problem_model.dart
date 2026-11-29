enum ProblemDifficulty {
  easy,
  medium,
  hard,
}

class TestCase {
  final String input;
  final String expectedOutput;
  final String? explanation;
  final bool isHidden;

  const TestCase({
    required this.input,
    required this.expectedOutput,
    this.explanation,
    this.isHidden = false,
  });
}

class ProblemModel {
  final String id;
  final String code; // e.g. "A", "B", "1"
  final String title;
  final ProblemDifficulty difficulty;
  final List<String> tags;
  final String description;
  final String inputFormat;
  final String outputFormat;
  final List<String> constraints;
  final List<TestCase> sampleTestCases;
  final List<TestCase> hiddenTestCases;
  final int timeLimitMs;
  final int memoryLimitMb;
  final int points;
  final bool isSolved;
  final int acceptanceRate;
  final Map<String, String> starterTemplates;

  const ProblemModel({
    required this.id,
    required this.code,
    required this.title,
    required this.difficulty,
    required this.tags,
    required this.description,
    required this.inputFormat,
    required this.outputFormat,
    required this.constraints,
    required this.sampleTestCases,
    this.hiddenTestCases = const [],
    this.timeLimitMs = 1000,
    this.memoryLimitMb = 256,
    this.points = 100,
    this.isSolved = false,
    this.acceptanceRate = 68,
    this.starterTemplates = const {},
  });

  String get starterTemplateForJava => starterTemplates['Java'] ?? '''class Solution {
    public int[] twoSum(int[] nums, int target) {
        Map<Integer, Integer> map = new HashMap<>();
        for (int i = 0; i < nums.length; i++) {
            int complement = target - nums[i];
            if (map.containsKey(complement)) {
                return new int[]{map.get(complement), i};
            }
            map.put(nums[i], i);
        }
        return new int[]{-1, -1};
    }
}''';
}
