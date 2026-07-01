// File: string_compression_interview.dart

// ============================================================
// STRING COMPRESSION
// ============================================================
//
// Problem:
// Given an array of characters, compress it in-place.
//
// Example:
// Input : ["a","a","b","b","c","c","c"]
// Output: ["a","2","b","2","c","3"]
//
// ============================================================
// APPROACHES
// ============================================================
//
// 1. Brute Force
// 2. Better (StringBuffer)
// 3. Optimal (Read Pointer + Write Pointer)
//
// ============================================================

void main() {
  List<List<String>> testCases = [
    ["a","a","b","b","c","c","c"],
    ["a"],
    ["a","b","b","b"],
    ["a","a","a","a"],
    ["a","b","c"],
  ];

  for (var chars in testCases) {
    print("Input    : $chars");
    print("Brute    : ${compressBrute(List.from(chars))}");
    print("Better   : ${compressBetter(List.from(chars))}");

    List<String> optimal = List.from(chars);
    int len = compressOptimal(optimal);
    print("Optimal  : ${optimal.sublist(0, len)}");
    print("--------------------------------");
  }
}

// ============================================================
// 1. BRUTE FORCE
// ============================================================
//
// Pattern:
// Traversal
//
// Time Complexity : O(n)
// Space Complexity: O(n)
// ============================================================

List<String> compressBrute(List<String> chars) {
  List<String> result = [];
  int i = 0;

  while (i < chars.length) {
    String current = chars[i];
    int count = 0;

    while (i < chars.length && chars[i] == current) {
      count++;
      i++;
    }

    result.add(current);

    if (count > 1) {
      result.addAll(count.toString().split(""));
    }
  }

  return result;
}

// ============================================================
// 2. BETTER
// ============================================================
//
// Pattern:
// Traversal + StringBuffer
//
// Time Complexity : O(n)
// Space Complexity: O(n)
// ============================================================

List<String> compressBetter(List<String> chars) {
  List<String> result = [];
  int i = 0;

  while (i < chars.length) {
    String current = chars[i];
    int count = 0;

    while (i < chars.length && chars[i] == current) {
      count++;
      i++;
    }

    result.add(current);

    if (count > 1) {
      StringBuffer sb = StringBuffer();
      sb.write(count);
      result.addAll(sb.toString().split(""));
    }
  }

  return result;
}

// ============================================================
// 3. OPTIMAL
// ============================================================
//
// Pattern:
// Same Direction Two Pointers
//
// read  -> scans the array
// write -> writes compressed result
//
// Why this approach?
// - In-place compression.
// - Single traversal.
// - Standard interview solution.
//
// Time Complexity : O(n)
// Space Complexity: O(1)
// ============================================================

int compressOptimal(List<String> chars) {
  int read = 0;
  int write = 0;

  while (read < chars.length) {
    String current = chars[read];
    int count = 0;

    while (read < chars.length && chars[read] == current) {
      read++;
      count++;
    }

    chars[write++] = current;

    if (count > 1) {
      for (String digit in count.toString().split("")) {
        chars[write++] = digit;
      }
    }
  }

  return write;
}
