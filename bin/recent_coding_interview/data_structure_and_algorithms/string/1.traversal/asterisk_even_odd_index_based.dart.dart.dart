// File: asterisk_even_odd_all_levels.dart

// ============================================================
// 🎯 PROBLEM:
// Add '*' after characters based on index
//
// Variations:
// 1. Even index
// 2. Odd index
//
// Example:
// Input  : "abcd"
// Even   : "a*bc*d"
// Odd    : "ab*cd*"
//
// ============================================================

void main() {
  String input = "abcd";

  print("Input              : $input");

  print("\n--- BRUTE ---");
  print("Even (Brute)       : ${evenBrute(input)}");
  print("Odd  (Brute)       : ${oddBrute(input)}");

  print("\n--- BETTER ---");
  print("Even (Better)      : ${evenBetter(input)}");
  print("Odd  (Better)      : ${oddBetter(input)}");

  print("\n--- OPTIMAL ---");
  print("Even (Optimal)     : ${evenOptimal(input)}");
  print("Odd  (Optimal)     : ${oddOptimal(input)}");
}

///////////////////////////////////////////////////////////////
// 🔴 BRUTE FORCE → O(n²)
//
// Uses string concatenation (+)
// Each operation creates new string
///////////////////////////////////////////////////////////////

String evenBrute(String s) {
  String result = "";

  for (int i = 0; i < s.length; i++) {
    if (i.isEven) {
      result += "${s[i]}*";
    } else {
      result += s[i];
    }
  }

  return result;
}

String oddBrute(String s) {
  String result = "";

  for (int i = 0; i < s.length; i++) {
    if (i.isOdd) {
      result += "${s[i]}*";
    } else {
      result += s[i];
    }
  }

  return result;
}

///////////////////////////////////////////////////////////////
// 🟡 BETTER → O(n)
//
// Uses StringBuffer (efficient)
///////////////////////////////////////////////////////////////

String evenBetter(String s) {
  StringBuffer sb = StringBuffer();

  for (int i = 0; i < s.length; i++) {
    sb.write(s[i]);

    if (i.isEven) {
      sb.write("*");
    }
  }

  return sb.toString();
}

String oddBetter(String s) {
  StringBuffer sb = StringBuffer();

  for (int i = 0; i < s.length; i++) {
    sb.write(s[i]);

    if (i.isOdd) {
      sb.write("*");
    }
  }

  return sb.toString();
}

///////////////////////////////////////////////////////////////
// 🟢 OPTIMAL → O(n)
//
// Functional style (clean, concise)
// Same complexity as better
///////////////////////////////////////////////////////////////

String evenOptimal(String s) {

  // Step 1: split
  // ["a", "b", "c", "d"]

  // Step 2: asMap
  // {0: "a", 1: "b", 2: "c", 3: "d"}

  // Step 3: entries
  // (0, a), (1, b), (2, c), (3, d)

  return s
      .split("")
      .asMap()
      .entries
      .map((e) {

        // =====================================
        // ITERATION 1
        // e.key = 0, e.value = "a"
        // =====================================
        // 0 is even → "a*"

        // =====================================
        // ITERATION 2
        // e.key = 1, e.value = "b"
        // =====================================
        // 1 is odd → "b"

        // =====================================
        // ITERATION 3
        // e.key = 2, e.value = "c"
        // =====================================
        // 2 is even → "c*"

        // =====================================
        // ITERATION 4
        // e.key = 3, e.value = "d"
        // =====================================
        // 3 is odd → "d"

        return e.key.isEven ? "${e.value}*" : e.value;

      })
      .join();

  // Final list after map:
  // ["a*", "b", "c*", "d"]

  // After join:
  // "a*bc*d"
}

String oddOptimal(String s) {

  // Step 1:
  // ["a","b","c","d"]

  // Step 2:
  // {0:a, 1:b, 2:c, 3:d}

  // Step 3:
  // (0,a), (1,b), (2,c), (3,d)

  return s
      .split("")
      .asMap()
      .entries
      .map((e) {

        // =====================================
        // ITERATION 1
        // e.key = 0, e.value = "a"
        // =====================================
        // 0 is NOT odd → "a"

        // =====================================
        // ITERATION 2
        // e.key = 1, e.value = "b"
        // =====================================
        // 1 is odd → "b*"

        // =====================================
        // ITERATION 3
        // e.key = 2, e.value = "c"
        // =====================================
        // 2 is NOT odd → "c"

        // =====================================
        // ITERATION 4
        // e.key = 3, e.value = "d"
        // =====================================
        // 3 is odd → "d*"

        return e.key.isOdd ? "${e.value}*" : e.value;

      })
      .join();

  // Final list:
  // ["a","b*","c","d*"]

  // Final string:
  // "ab*cd*"
}
