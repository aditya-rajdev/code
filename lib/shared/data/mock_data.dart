import 'package:flutter/material.dart';
import '../models/contest_model.dart';
import '../models/leaderboard_entry.dart';
import '../models/problem_model.dart';
import '../models/user_model.dart';

class TrendingCompany {
  final String name;
  final String questionCount;
  final String trendCount;
  final Color logoBgColor;
  final String logoLetter;

  const TrendingCompany({
    required this.name,
    required this.questionCount,
    required this.trendCount,
    required this.logoBgColor,
    required this.logoLetter,
  });
}

class MockData {
  static const UserModel currentUser = UserModel(
    id: 'user_1',
    username: 'AdityaRaj',
    fullName: 'Aditya Raj',
    email: 'adityaraj@example.com',
    avatarLetter: 'A',
    rating: 1247,
    globalRank: 'Top 5%',
    streak: 18,
    longestStreak: 28,
    totalActiveDays: 94,
    problemsSolved: 142,
    contestsParticipated: 18,
    wins: 42,
    winRate: 76.5,
    college: 'IIT Delhi',
    department: 'Computer Science & Engineering',
    semester: 5,
    preferredLanguage: 'Java',
    bio: 'Think. Code. Compete. Aiming for Grandmaster on CodeArena! 🚀',
  );

  static const List<TrendingCompany> trendingCompanies = [
    TrendingCompany(
      name: 'Google',
      questionCount: '2,301 Questions',
      trendCount: '16',
      logoBgColor: Color(0xFFEA4335),
      logoLetter: 'G',
    ),
    TrendingCompany(
      name: 'Amazon',
      questionCount: '2,008 Questions',
      trendCount: '25',
      logoBgColor: Color(0xFFFF9900),
      logoLetter: 'A',
    ),
    TrendingCompany(
      name: 'Microsoft',
      questionCount: '1,845 Questions',
      trendCount: '12',
      logoBgColor: Color(0xFF00A4EF),
      logoLetter: 'M',
    ),
    TrendingCompany(
      name: 'Meta',
      questionCount: '1,620 Questions',
      trendCount: '19',
      logoBgColor: Color(0xFF0668E1),
      logoLetter: 'M',
    ),
  ];

  static final List<ProblemModel> problems = [
    ProblemModel(
      id: 'p_two_sum',
      code: '1',
      title: 'Two Sum',
      difficulty: ProblemDifficulty.easy,
      tags: ['DSA', 'Array', 'Hash Table', 'Math'],
      description:
          'Given an array of integers nums and an integer target, return indices of the two numbers such that they add up to target.\n\nYou may assume that each input would have exactly one solution, and you may not use the same element twice.\n\nYou can return the answer in any order.',
      inputFormat:
          'First line contains n (size of array).\nSecond line contains n space-separated integers.\nThird line contains target.',
      outputFormat:
          'Return an array of two integers representing indices [index1, index2].',
      constraints: [
        '2 <= nums.length <= 10^4',
        '-10^9 <= nums[i] <= 10^9',
        '-10^9 <= target <= 10^9',
        'Only one valid answer exists.',
      ],
      sampleTestCases: [
        const TestCase(
          input: 'nums = [2,7,11,15], target = 9',
          expectedOutput: '[0, 1]',
          explanation: 'Because nums[0] + nums[1] == 9, we return [0, 1].',
        ),
        const TestCase(
          input: 'nums = [3,2,4], target = 6',
          expectedOutput: '[1, 2]',
          explanation: 'Because nums[1] + nums[2] == 6, we return [1, 2].',
        ),
      ],
      hiddenTestCases: [
        const TestCase(
          input: 'nums = [3,3], target = 6',
          expectedOutput: '[0, 1]',
          isHidden: true,
        ),
        const TestCase(
          input: 'nums = [1,5,8,12,19], target = 20',
          expectedOutput: '[0, 4]',
          isHidden: true,
        ),
      ],
      points: 100,
      acceptanceRate: 74,
      starterTemplates: {
        'Java': '''class Solution {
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
}''',
        'C++': '''#include <vector>
#include <unordered_map>
using namespace std;

class Solution {
public:
    vector<int> twoSum(vector<int>& nums, int target) {
        unordered_map<int, int> seen;
        for (int i = 0; i < nums.size(); ++i) {
            int complement = target - nums[i];
            if (seen.count(complement)) {
                return {seen[complement], i};
            }
            seen[nums[i]] = i;
        }
        return {};
    }
};''',
        'Python': '''class Solution:
    def twoSum(self, nums: list[int], target: int) -> list[int]:
        seen = {}
        for i, num in enumerate(nums):
            complement = target - num
            if complement in seen:
                return [seen[complement], i]
            seen[num] = i
        return []''',
      },
    ),
    ProblemModel(
      id: 'p_array_reverse',
      code: '2',
      title: 'Array Reverse',
      difficulty: ProblemDifficulty.easy,
      tags: ['DSA', 'Array', 'Two Pointers'],
      description:
          'Given an array of integers, reverse the array in-place with O(1) auxiliary memory.',
      inputFormat: 'First line contains integer n. Second line contains n integers.',
      outputFormat: 'Return the reversed array.',
      constraints: ['1 <= n <= 10^5', '-10^6 <= arr[i] <= 10^6'],
      sampleTestCases: [
        const TestCase(
          input: '[1, 2, 3, 4, 5]',
          expectedOutput: '[5, 4, 3, 2, 1]',
        ),
      ],
      points: 100,
      acceptanceRate: 88,
    ),
    ProblemModel(
      id: 'p_second_highest_salary',
      code: '3',
      title: 'Second Highest Salary',
      difficulty: ProblemDifficulty.easy,
      tags: ['SQL', 'Database'],
      description:
          'Write an SQL query to report the second highest salary from the Employee table. If there is no second highest salary, return null.',
      inputFormat: 'Employee table with id (int), salary (int).',
      outputFormat: 'Single row table with SecondHighestSalary column.',
      constraints: ['1 <= Employee.length <= 10^4'],
      sampleTestCases: [
        const TestCase(
          input: 'Employee = [[1, 100], [2, 200], [3, 300]]',
          expectedOutput: '200',
        ),
      ],
      points: 100,
      acceptanceRate: 62,
    ),
    ProblemModel(
      id: 'p_rate_limiter',
      code: '4',
      title: 'Design API Rate Limiter',
      difficulty: ProblemDifficulty.medium,
      tags: ['API', 'System Design'],
      description:
          'Implement a Token Bucket or Sliding Window Log algorithm to rate limit HTTP API requests for each client IP within a rolling time window.',
      inputFormat: 'Capacity of bucket, refill rate per second, request timestamps.',
      outputFormat: 'List of booleans representing HTTP 200 OK or 429 Too Many Requests.',
      constraints: ['1 <= requests.length <= 10^5'],
      sampleTestCases: [
        const TestCase(
          input: 'capacity = 3, refillRate = 1/sec, requests = [0s, 0s, 0s, 0s]',
          expectedOutput: '[true, true, true, false]',
        ),
      ],
      points: 200,
      acceptanceRate: 55,
    ),
    ProblemModel(
      id: 'p_lru_cache',
      code: '5',
      title: 'Design LRU Cache Object',
      difficulty: ProblemDifficulty.medium,
      tags: ['OOP', 'Design Patterns'],
      description:
          'Design a Data Structure for a Least Recently Used (LRU) Cache using Object-Oriented Programming principles with O(1) time complexity for get and put operations.',
      inputFormat: 'Capacity integer and list of get/put operations.',
      outputFormat: 'List of return values from get calls.',
      constraints: ['1 <= capacity <= 3000'],
      sampleTestCases: [
        const TestCase(
          input: 'LRUCache(2), put(1,1), put(2,2), get(1), put(3,3), get(2)',
          expectedOutput: '[null, null, null, 1, null, -1]',
        ),
      ],
      points: 200,
      acceptanceRate: 48,
    ),
    ProblemModel(
      id: 'p_longest_subarray',
      code: '6',
      title: 'Longest Subarray with Sum K',
      difficulty: ProblemDifficulty.medium,
      tags: ['DSA', 'Sliding Window', 'Hash Table', 'Prefix Sum'],
      description:
          'Given an array of integers and an integer k, find the length of the longest continuous subarray whose elements sum up to k.',
      inputFormat: 'n, followed by n integers, followed by target k.',
      outputFormat: 'Single integer representing length of longest subarray.',
      constraints: ['1 <= n <= 10^5', '-10^4 <= arr[i] <= 10^4'],
      sampleTestCases: [
        const TestCase(
          input: 'arr = [10, 5, 2, 7, 1, 9], k = 15',
          expectedOutput: '4',
          explanation: 'Subarray [5, 2, 7, 1] has sum 15 and length 4.',
        ),
      ],
      points: 200,
      acceptanceRate: 52,
    ),
    ProblemModel(
      id: 'p_palindrome',
      code: '7',
      title: 'Palindrome Partitioning',
      difficulty: ProblemDifficulty.medium,
      tags: ['DSA', 'String', 'Backtracking', 'Dynamic Programming'],
      description:
          'Given a string s, partition s such that every substring of the partition is a palindrome. Return all possible palindrome partitioning of s.',
      inputFormat: 'A single string s.',
      outputFormat: 'List of lists containing partitioned palindrome strings.',
      constraints: ['1 <= s.length <= 16', 's contains only lowercase English letters.'],
      sampleTestCases: [
        const TestCase(
          input: 's = "aab"',
          expectedOutput: '[["a","a","b"],["aa","b"]]',
        ),
      ],
      points: 250,
      acceptanceRate: 46,
    ),
    ProblemModel(
      id: 'p_max_profit',
      code: '8',
      title: 'Maximum Profit in Stock Trading',
      difficulty: ProblemDifficulty.hard,
      tags: ['DSA', 'Dynamic Programming', 'State Machine', 'Greedy'],
      description:
          'You are given an array prices where prices[i] is the price of a given stock on the ith day, and an integer k representing maximum transactions allowed. Find the maximum profit you can achieve.',
      inputFormat: 'k and array of daily prices.',
      outputFormat: 'Maximum achievable profit.',
      constraints: ['1 <= k <= 100', '1 <= prices.length <= 1000'],
      sampleTestCases: [
        const TestCase(
          input: 'k = 2, prices = [3,2,6,5,0,3]',
          expectedOutput: '7',
          explanation: 'Buy day 2 (price 2), sell day 3 (price 6), profit 4. Then buy day 5 (price 0) and sell day 6 (price 3), profit 3. Total = 7.',
        ),
      ],
      points: 300,
      acceptanceRate: 31,
    ),
  ];

  static final List<ContestModel> contests = [
    ContestModel(
      id: 'c_global_1',
      title: 'CodeArena Global Contest #42',
      organizer: 'CodeArena Official',
      type: ContestType.global,
      status: ContestStatus.upcoming,
      startTime: DateTime.now().add(const Duration(days: 2, hours: 14, minutes: 32)),
      durationMinutes: 120,
      participantsCount: 4280,
      questionsCount: 4,
      difficulty: 'Rated',
      isRegistered: true,
      timeToStartFormatted: 'Starts in 2d 14h',
      description: 'The weekly premier competitive coding showdown open to engineers and students worldwide. Features 4 algorithmic problems with language-neutral scoring.',
    ),
    ContestModel(
      id: 'c_college_1',
      title: 'IIT Tech Fest Inter-College Cup',
      organizer: 'IIT Delhi Coding Club',
      type: ContestType.college,
      status: ContestStatus.upcoming,
      startTime: DateTime.now().add(const Duration(days: 3, hours: 10)),
      durationMinutes: 180,
      participantsCount: 840,
      questionsCount: 5,
      difficulty: 'College Only',
      isRegistered: false,
      timeToStartFormatted: 'Starts in 3d 10h',
      description: 'Annual inter-collegiate coding clash. Verify your college domain email or student ID to unlock contest entry.',
      eligibility: 'IIT Delhi and verified affiliated engineering university students.',
    ),
    ContestModel(
      id: 'c_duel_1',
      title: '1v1 Duel Arena Fast-Match',
      organizer: 'Multiplayer System',
      type: ContestType.duel1v1,
      status: ContestStatus.live,
      startTime: DateTime.now(),
      durationMinutes: 30,
      participantsCount: 2,
      questionsCount: 1,
      difficulty: 'Matchmaking',
      isRegistered: true,
      timeToStartFormatted: 'Starts Now',
      description: 'Instant head-to-head live duel against friends or random peers with anti-cheat protection.',
    ),
    ContestModel(
      id: 'c_squad_1',
      title: '2v2 Squad Battle Arena',
      organizer: 'Multiplayer System',
      type: ContestType.squad2v2,
      status: ContestStatus.live,
      startTime: DateTime.now(),
      durationMinutes: 45,
      participantsCount: 4,
      questionsCount: 2,
      difficulty: 'Team Play',
      isRegistered: false,
      timeToStartFormatted: 'Starts Now',
      description: 'Team up with a friend to outcode the opponent duo. Scores are summed across team members.',
    ),
    ContestModel(
      id: 'c_group_1',
      title: 'Group Room Championship (10 Players)',
      organizer: 'Community Room',
      type: ContestType.group,
      status: ContestStatus.live,
      startTime: DateTime.now(),
      durationMinutes: 60,
      participantsCount: 10,
      questionsCount: 3,
      difficulty: 'Individual Ranking',
      isRegistered: false,
      timeToStartFormatted: 'Starts Now',
      description: 'Private lobby where multiple participants solve identical problem sets with individual live rankings.',
    ),
    ContestModel(
      id: 'c_weekly_past',
      title: 'Weekly Contest #41',
      organizer: 'CodeArena Official',
      type: ContestType.global,
      status: ContestStatus.completed,
      startTime: DateTime.now().subtract(const Duration(days: 5)),
      durationMinutes: 120,
      participantsCount: 3950,
      questionsCount: 4,
      difficulty: 'Rated',
      isRegistered: true,
      timeToStartFormatted: 'Completed',
    ),
  ];

  static final List<LeaderboardEntry> globalLeaderboard = [
    const LeaderboardEntry(
      rank: 1,
      username: 'CodeMaster',
      fullName: 'Alexandre Dubois',
      avatarLetter: 'C',
      rating: 2900,
      streak: 52,
      problemsSolved: 642,
      wins: 114,
      winRate: 88.4,
      college: 'MIT',
    ),
    const LeaderboardEntry(
      rank: 2,
      username: 'DevRush',
      fullName: 'Elena Rostova',
      avatarLetter: 'D',
      rating: 2795,
      streak: 47,
      problemsSolved: 580,
      wins: 98,
      winRate: 84.1,
      college: 'Stanford',
    ),
    const LeaderboardEntry(
      rank: 3,
      username: 'AryaCoder',
      fullName: 'Arya Sharma',
      avatarLetter: 'A',
      rating: 2650,
      streak: 41,
      problemsSolved: 495,
      wins: 82,
      winRate: 79.5,
      college: 'IIT Bombay',
    ),
    const LeaderboardEntry(
      rank: 4,
      username: 'HackLegend',
      fullName: 'Marcus Vance',
      avatarLetter: 'H',
      rating: 2530,
      streak: 38,
      problemsSolved: 430,
      wins: 71,
      winRate: 76.2,
      college: 'UC Berkeley',
    ),
    const LeaderboardEntry(
      rank: 5,
      username: 'AdityaRaj',
      fullName: 'Aditya Raj',
      avatarLetter: 'A',
      rating: 2475,
      streak: 36,
      problemsSolved: 392,
      wins: 65,
      winRate: 74.8,
      college: 'IIT Delhi',
      isCurrentUser: true,
    ),
    const LeaderboardEntry(
      rank: 6,
      username: 'SyntaxQueen',
      fullName: 'Sophia Lin',
      avatarLetter: 'S',
      rating: 2420,
      streak: 32,
      problemsSolved: 370,
      wins: 58,
      winRate: 71.9,
      college: 'NUS Singapore',
    ),
    const LeaderboardEntry(
      rank: 7,
      username: 'ByteWizard',
      fullName: 'Vikram Mehta',
      avatarLetter: 'B',
      rating: 2380,
      streak: 29,
      problemsSolved: 345,
      wins: 54,
      winRate: 69.8,
      college: 'IIT Delhi',
    ),
    const LeaderboardEntry(
      rank: 8,
      username: 'AlgoNinja',
      fullName: 'Kenji Sato',
      avatarLetter: 'N',
      rating: 2310,
      streak: 25,
      problemsSolved: 310,
      wins: 48,
      winRate: 67.2,
      college: 'Univ of Tokyo',
    ),
  ];

  static final List<LeaderboardEntry> collegeLeaderboard = [
    const LeaderboardEntry(
      rank: 1,
      username: 'AryaCoder',
      fullName: 'Arya Sharma',
      avatarLetter: 'A',
      rating: 2650,
      streak: 41,
      problemsSolved: 495,
      wins: 82,
      winRate: 79.5,
      college: 'IIT Delhi',
    ),
    const LeaderboardEntry(
      rank: 2,
      username: 'AdityaRaj',
      fullName: 'Aditya Raj',
      avatarLetter: 'A',
      rating: 2475,
      streak: 36,
      problemsSolved: 392,
      wins: 65,
      winRate: 74.8,
      college: 'IIT Delhi',
      isCurrentUser: true,
    ),
    const LeaderboardEntry(
      rank: 3,
      username: 'ByteWizard',
      fullName: 'Vikram Mehta',
      avatarLetter: 'B',
      rating: 2380,
      streak: 29,
      problemsSolved: 345,
      wins: 54,
      winRate: 69.8,
      college: 'IIT Delhi',
    ),
    const LeaderboardEntry(
      rank: 4,
      username: 'RohanDev',
      fullName: 'Rohan Verma',
      avatarLetter: 'R',
      rating: 2190,
      streak: 19,
      problemsSolved: 280,
      wins: 39,
      winRate: 64.0,
      college: 'IIT Delhi',
    ),
    const LeaderboardEntry(
      rank: 5,
      username: 'PriyaCodes',
      fullName: 'Priya Sen',
      avatarLetter: 'P',
      rating: 2050,
      streak: 15,
      problemsSolved: 230,
      wins: 31,
      winRate: 61.5,
      college: 'IIT Delhi',
    ),
  ];

  static final List<LeaderboardEntry> friendsLeaderboard = [
    const LeaderboardEntry(
      rank: 1,
      username: 'CodeMaster',
      fullName: 'Alexandre Dubois',
      avatarLetter: 'C',
      rating: 2900,
      streak: 52,
      problemsSolved: 642,
      wins: 114,
      winRate: 88.4,
    ),
    const LeaderboardEntry(
      rank: 2,
      username: 'AdityaRaj',
      fullName: 'Aditya Raj',
      avatarLetter: 'A',
      rating: 2475,
      streak: 36,
      problemsSolved: 392,
      wins: 65,
      winRate: 74.8,
      isCurrentUser: true,
    ),
    const LeaderboardEntry(
      rank: 3,
      username: 'ByteWizard',
      fullName: 'Vikram Mehta',
      avatarLetter: 'B',
      rating: 2380,
      streak: 29,
      problemsSolved: 345,
      wins: 54,
      winRate: 69.8,
    ),
    const LeaderboardEntry(
      rank: 4,
      username: 'HackLegend',
      fullName: 'Marcus Vance',
      avatarLetter: 'H',
      rating: 2530,
      streak: 38,
      problemsSolved: 430,
      wins: 71,
      winRate: 76.2,
    ),
  ];
}
