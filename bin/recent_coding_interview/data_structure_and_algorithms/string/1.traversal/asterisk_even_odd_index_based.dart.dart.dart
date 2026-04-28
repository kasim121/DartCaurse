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
  return s
      .split("")
      .asMap()
      .entries
      .map((e) => e.key.isEven ? "${e.value}*" : e.value)
      .join();
}

String oddOptimal(String s) {
  return s
      .split("")
      .asMap()
      .entries
      .map((e) => e.key.isOdd ? "${e.value}*" : e.value)
      .join();
}
