// File: ignore_spaces_even_odd_all_levels.dart

// ============================================================
// 🎯 PROBLEM:
// Add '*' after characters based on EVEN / ODD position,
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
    print("Even B  : \"${evenIgnoreSpacesBrute(input)}\"");
    print("Odd  B  : \"${oddIgnoreSpacesBrute(input)}\"");
    print("Even BT : \"${evenIgnoreSpacesBetter(input)}\"");
    print("Odd  BT : \"${oddIgnoreSpacesBetter(input)}\"");
    print("Even OP : \"${evenIgnoreSpacesOptimal(input)}\"");
    print("Odd  OP : \"${oddIgnoreSpacesOptimal(input)}\"");
    print("---------------------------------------------");
  }
}

///////////////////////////////////////////////////////////////
// 🔴 BRUTE FORCE → O(n²)
///////////////////////////////////////////////////////////////

String evenIgnoreSpacesBrute(String s) {
  String result = "";
  int charIndex = 0;

  for (int i = 0; i < s.length; i++) {
    result += s[i];

    if (s[i] != ' ') {
      if (charIndex.isEven) {
        result += "*";
      }
      charIndex++;
    }
  }

  return result;
}

String oddIgnoreSpacesBrute(String s) {
  String result = "";
  int charIndex = 0;

  for (int i = 0; i < s.length; i++) {
    result += s[i];

    if (s[i] != ' ') {
      if (charIndex.isOdd) {
        result += "*";
      }
      charIndex++;
    }
  }

  return result;
}

///////////////////////////////////////////////////////////////
// 🟡 BETTER → O(n)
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

String oddIgnoreSpacesBetter(String s) {
  StringBuffer sb = StringBuffer();
  int charIndex = 0;

  for (int i = 0; i < s.length; i++) {
    sb.write(s[i]);

    if (s[i] != ' ') {
      if (charIndex.isOdd) {
        sb.write("*");
      }
      charIndex++;
    }
  }

  return sb.toString();
}

///////////////////////////////////////////////////////////////
// 🟢 OPTIMAL (Functional Style) → O(n)
///////////////////////////////////////////////////////////////

String evenIgnoreSpacesOptimal(String s) {
  int charIndex = 0;

  return s
      .split("") // ["a"," ","b"," ","c"," ","d"]
      .map((ch) {

        // =====================================
        // ITERATION 1 → ch = "a"
        // =====================================
        if (ch == " ") return ch; // false

        // charIndex = 0 → EVEN → add '*'
        String res = charIndex.isEven ? "$ch*" : ch;
        // res = "a*"

        charIndex++; // charIndex = 1
        return res;

        // =====================================
        // ITERATION 2 → ch = " "
        // =====================================
        // return " "
        // charIndex still = 1

        // =====================================
        // ITERATION 3 → ch = "b"
        // =====================================
        // charIndex = 1 → ODD → no '*'
        // res = "b"
        // charIndex = 2

        // =====================================
        // ITERATION 4 → ch = " "
        // =====================================
        // return " "
        // charIndex still = 2

        // =====================================
        // ITERATION 5 → ch = "c"
        // =====================================
        // charIndex = 2 → EVEN → add '*'
        // res = "c*"
        // charIndex = 3

        // =====================================
        // ITERATION 6 → ch = " "
        // =====================================
        // return " "
        // charIndex still = 3

        // =====================================
        // ITERATION 7 → ch = "d"
        // =====================================
        // charIndex = 3 → ODD → no '*'
        // res = "d"
        // charIndex = 4

      })
      .join();

  // Final:
  // ["a*"," ","b"," ","c*"," ","d"]
  // "a* b c* d"
}

///////////////////////////////////////////////////////////////
// 🔵 ODD IGNORE SPACES
///////////////////////////////////////////////////////////////

String oddIgnoreSpacesOptimal(String s) {
  int charIndex = 0;

  return s
      .split("")
      .map((ch) {

        // =====================================
        // ITERATION 1 → ch = "a"
        // =====================================
        if (ch == " ") return ch;

        // charIndex = 0 → EVEN → no '*'
        String res = charIndex.isOdd ? "$ch*" : ch;
        // res = "a"

        charIndex++; // charIndex = 1
        return res;

        // =====================================
        // ITERATION 2 → ch = " "
        // =====================================
        // return " "
        // charIndex still = 1

        // =====================================
        // ITERATION 3 → ch = "b"
        // =====================================
        // charIndex = 1 → ODD → add '*'
        // res = "b*"
        // charIndex = 2

        // =====================================
        // ITERATION 4 → ch = " "
        // =====================================
        // return " "
        // charIndex still = 2

        // =====================================
        // ITERATION 5 → ch = "c"
        // =====================================
        // charIndex = 2 → EVEN → no '*'
        // res = "c"
        // charIndex = 3

        // =====================================
        // ITERATION 6 → ch = " "
        // =====================================
        // return " "
        // charIndex still = 3

        // =====================================
        // ITERATION 7 → ch = "d"
        // =====================================
        // charIndex = 3 → ODD → add '*'
        // res = "d*"
        // charIndex = 4

      })
      .join();

  // Final:
  // ["a"," ","b*"," ","c"," ","d*"]
  // "a b* c d*"
}

///////////////////////////////////////////////////////////////
// 🧪 EXPECTED OUTPUTS
//
// EVEN (Ignore Spaces):
// "a b c d"   → "a* b c* d"
// "abcd"      → "a*bc*d"
// "a  b   c"  → "a*  b   c*"
// "  a b c  " → "  a* b c*  "
// "a"         → "a*"
// "   "       → "   "
// "x y z w"   → "x* y z* w"
// "a b  c d"  → "a* b  c* d"
//
// ODD (Ignore Spaces):
// "a b c d"   → "a b* c d*"
// "abcd"      → "ab*cd*"
// "a  b   c"  → "a  b*   c"
// "  a b c  " → "  a b* c  "
// "a"         → "a"
// "   "       → "   "
// "x y z w"   → "x y* z w*"
// "a b  c d"  → "a b*  c d*"
///////////////////////////////////////////////////////////////
