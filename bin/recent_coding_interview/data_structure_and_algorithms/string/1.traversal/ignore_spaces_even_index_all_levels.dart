// File: ignore_spaces_even_index_all_levels.dart

// ============================================================
// 🎯 PROBLEM:
// Add '*' after characters at EVEN position,
// considering ONLY non-space characters.
//
// ✔ Spaces remain in output
// ❌ Spaces are NOT counted in indexing
// ============================================================

void main() {
  List<String> testCases = [
    "a b c d",
    "abcd",
    "a  b   c",
    "  a b c  ",
    "a",
    "   ",
    "x y z w",
    "a b  c d"
  ];

  for (String input in testCases) {
    print("Input   : \"$input\"");
    print("Brute   : \"${evenIgnoreSpacesBrute(input)}\"");
    print("Better  : \"${evenIgnoreSpacesBetter(input)}\"");
    print("Optimal : \"${evenIgnoreSpacesOptimal(input)}\"");
    print("-----------------------------------------");
  }
}

///////////////////////////////////////////////////////////////
// 🔴 BRUTE FORCE → O(n²)
//
// Uses string concatenation (+)
// Creates new string every time
///////////////////////////////////////////////////////////////

String evenIgnoreSpacesBrute(String s) {
  String result = "";
  int charIndex = 0;

  for (int i = 0; i < s.length; i++) {
    result += s[i]; // ❌ new string

    if (s[i] != ' ') {
      if (charIndex.isEven) {
        result += "*"; // ❌ new string
      }
      charIndex++;
    }
  }

  return result;
}

///////////////////////////////////////////////////////////////
// 🟡 BETTER → O(n)
//
// Uses StringBuffer
///////////////////////////////////////////////////////////////

String evenIgnoreSpacesBetter(String s) {
  StringBuffer sb = StringBuffer();
  int charIndex = 0;

  for (int i = 0; i < s.length; i++) {
    sb.write(s[i]);

    if (s[i] != ' ') {
      if (charIndex.isEven) {
        sb.write("*");
      }
      charIndex++;
    }
  }

  return sb.toString();
}

///////////////////////////////////////////////////////////////
// 🟢 OPTIMAL → O(n)
//
// Functional style (same complexity)
// Not faster than StringBuffer
///////////////////////////////////////////////////////////////

String evenIgnoreSpacesOptimal(String s) {
  int charIndex = 0;

  return s
      .split("")
      .map((ch) {
        if (ch == " ") return ch;

        String res = charIndex.isEven ? "$ch*" : ch;
        charIndex++;
        return res;
      })
      .join();
}

///////////////////////////////////////////////////////////////
// 🧪 EXPECTED OUTPUTS
//
// "a b c d"   → "a* b c* d"
// "abcd"      → "a*bc*d"
// "a  b   c"  → "a*  b   c*"
// "  a b c  " → "  a* b c*  "
// "a"         → "a*"
// "   "       → "   "
// "x y z w"   → "x* y z* w"
// "a b  c d"  → "a* b  c* d"
///////////////////////////////////////////////////////////////
