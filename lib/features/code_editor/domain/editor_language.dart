import 'package:highlight/highlight.dart';
import 'package:highlight/languages/cpp.dart';
import 'package:highlight/languages/cs.dart';
import 'package:highlight/languages/dart.dart';
import 'package:highlight/languages/go.dart';
import 'package:highlight/languages/java.dart';
import 'package:highlight/languages/javascript.dart';
import 'package:highlight/languages/kotlin.dart';
import 'package:highlight/languages/php.dart';
import 'package:highlight/languages/python.dart';
import 'package:highlight/languages/ruby.dart';
import 'package:highlight/languages/rust.dart';
import 'package:highlight/languages/swift.dart';
import 'package:highlight/languages/typescript.dart';

class EditorLanguage {
  final String id;
  final String name;
  final String extension;
  final Mode mode;
  final String defaultTemplate;

  const EditorLanguage({
    required this.id,
    required this.name,
    required this.extension,
    required this.mode,
    required this.defaultTemplate,
  });

  static final List<EditorLanguage> supportedLanguages = [
    EditorLanguage(
      id: 'java',
      name: 'Java',
      extension: '.java',
      mode: java,
      defaultTemplate: '''import java.util.*;

class Solution {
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
    ),
    EditorLanguage(
      id: 'cpp',
      name: 'C++',
      extension: '.cpp',
      mode: cpp,
      defaultTemplate: '''#include <iostream>
#include <vector>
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
    ),
    EditorLanguage(
      id: 'c',
      name: 'C',
      extension: '.c',
      mode: cpp, // Uses C/C++ lexer
      defaultTemplate: '''#include <stdio.h>
#include <stdlib.h>

/**
 * Note: The returned array must be malloced, assume caller calls free().
 */
int* twoSum(int* nums, int numsSize, int target, int* returnSize) {
    int* result = (int*)malloc(2 * sizeof(int));
    *returnSize = 2;
    for (int i = 0; i < numsSize; i++) {
        for (int j = i + 1; j < numsSize; j++) {
            if (nums[i] + nums[j] == target) {
                result[0] = i;
                result[1] = j;
                return result;
            }
        }
    }
    return NULL;
}''',
    ),
    EditorLanguage(
      id: 'python',
      name: 'Python',
      extension: '.py',
      mode: python,
      defaultTemplate: '''class Solution:
    def twoSum(self, nums: list[int], target: int) -> list[int]:
        seen = {}
        for i, num in enumerate(nums):
            complement = target - num
            if complement in seen:
                return [seen[complement], i]
            seen[num] = i
        return []''',
    ),
    EditorLanguage(
      id: 'javascript',
      name: 'JavaScript',
      extension: '.js',
      mode: javascript,
      defaultTemplate: '''/**
 * @param {number[]} nums
 * @param {number} target
 * @return {number[]}
 */
var twoSum = function(nums, target) {
    const map = new Map();
    for (let i = 0; i < nums.length; i++) {
        const complement = target - nums[i];
        if (map.has(complement)) {
            return [map.get(complement), i];
        }
        map.set(nums[i], i);
    }
    return [];
};''',
    ),
    EditorLanguage(
      id: 'typescript',
      name: 'TypeScript',
      extension: '.ts',
      mode: typescript,
      defaultTemplate: '''function twoSum(nums: number[], target: number): number[] {
    const map = new Map<number, number>();
    for (let i = 0; i < nums.length; i++) {
        const complement = target - nums[i];
        if (map.has(complement)) {
            return [map.get(complement)!, i];
        }
        map.set(nums[i], i);
    }
    return [];
}''',
    ),
    EditorLanguage(
      id: 'go',
      name: 'Go',
      extension: '.go',
      mode: go,
      defaultTemplate: '''package main

func twoSum(nums []int, target int) []int {
    seen := make(map[int]int)
    for i, num := range nums {
        complement := target - num
        if idx, ok := seen[complement]; ok {
            return []int{idx, i}
        }
        seen[num] = i
    }
    return nil
}''',
    ),
    EditorLanguage(
      id: 'rust',
      name: 'Rust',
      extension: '.rs',
      mode: rust,
      defaultTemplate: '''use std::collections::HashMap;

impl Solution {
    pub fn two_sum(nums: Vec<i32>, target: i32) -> Vec<i32> {
        let mut map = HashMap::new();
        for (i, &num) in nums.iter().enumerate() {
            let complement = target - num;
            if let Some(&prev_idx) = map.get(&complement) {
                return vec![prev_idx as i32, i as i32];
            }
            map.insert(num, i);
        }
        vec![]
    }
}''',
    ),
    EditorLanguage(
      id: 'csharp',
      name: 'C#',
      extension: '.cs',
      mode: cs,
      defaultTemplate: '''public class Solution {
    public int[] TwoSum(int[] nums, int target) {
        Dictionary<int, int> map = new Dictionary<int, int>();
        for (int i = 0; i < nums.Length; i++) {
            int complement = target - nums[i];
            if (map.ContainsKey(complement)) {
                return new int[] { map[complement], i };
            }
            map[nums[i]] = i;
        }
        return new int[0];
    }
}''',
    ),
    EditorLanguage(
      id: 'kotlin',
      name: 'Kotlin',
      extension: '.kt',
      mode: kotlin,
      defaultTemplate: '''class Solution {
    fun twoSum(nums: IntArray, target: Int): IntArray {
        val map = HashMap<Int, Int>()
        for (i in nums.indices) {
            val complement = target - nums[i]
            if (map.containsKey(complement)) {
                return intArrayOf(map[complement]!, i)
            }
            map[nums[i]] = i
        }
        return intArrayOf(-1, -1)
    }
}''',
    ),
    EditorLanguage(
      id: 'dart',
      name: 'Dart',
      extension: '.dart',
      mode: dart,
      defaultTemplate: '''class Solution {
  List<int> twoSum(List<int> nums, int target) {
    final Map<int, int> map = {};
    for (int i = 0; i < nums.length; i++) {
      final complement = target - nums[i];
      if (map.containsKey(complement)) {
        return [map[complement]!, i];
      }
      map[nums[i]] = i;
    }
    return [-1, -1];
  }
}''',
    ),
    EditorLanguage(
      id: 'swift',
      name: 'Swift',
      extension: '.swift',
      mode: swift,
      defaultTemplate: '''class Solution {
    func twoSum(_ nums: [Int], _ target: Int) -> [Int] {
        var map = [Int: Int]()
        for (i, num) in nums.enumerated() {
            let complement = target - num
            if let prev = map[complement] {
                return [prev, i]
            }
            map[num] = i
        }
        return []
    }
}''',
    ),
    EditorLanguage(
      id: 'php',
      name: 'PHP',
      extension: '.php',
      mode: php,
      defaultTemplate: '''class Solution {
    /**
     * @param Integer[] \$nums
     * @param Integer \$target
     * @return Integer[]
     */
    function twoSum(\$nums, \$target) {
        \$map = [];
        foreach (\$nums as \$i => \$num) {
            \$comp = \$target - \$num;
            if (isset(\$map[\$comp])) {
                return [\$map[\$comp], \$i];
            }
            \$map[\$num] = \$i;
        }
        return [];
    }
}''',
    ),
    EditorLanguage(
      id: 'ruby',
      name: 'Ruby',
      extension: '.rb',
      mode: ruby,
      defaultTemplate: '''# @param {Integer[]} nums
# @param {Integer} target
# @return {Integer[]}
def two_sum(nums, target)
    seen = {}
    nums.each_with_index do |num, i|
        comp = target - num
        return [seen[comp], i] if seen.key?(comp)
        seen[num] = i
    end
    []
end''',
    ),
  ];

  static EditorLanguage get defaultLang => supportedLanguages.first; // Java

  static EditorLanguage findById(String id) {
    return supportedLanguages.firstWhere(
      (lang) => lang.id.toLowerCase() == id.toLowerCase(),
      orElse: () => defaultLang,
    );
  }

  static EditorLanguage findByName(String name) {
    return supportedLanguages.firstWhere(
      (lang) => lang.name.toLowerCase() == name.toLowerCase(),
      orElse: () => defaultLang,
    );
  }
}
