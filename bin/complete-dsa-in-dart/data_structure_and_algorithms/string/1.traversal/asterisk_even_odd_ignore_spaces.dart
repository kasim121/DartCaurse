// File: ignore_spaces_even_odd.dart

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
  ];

  for (String input in testCases) {

    print("Input   : \"$input\"");

    print("Even B  : \"${evenIgnoreSpacesBrute(input)}\"");


    print("Even OP : \"${evenIgnoreSpacesOptimal(input)}\"");



    print("--------------------------------------");
  }
}

///////////////////////////////////////////////////////////////
// 1️⃣ BRUTE FORCE → O(n²)
//
// Uses normal string concatenation.
// Every concatenation creates a new string.
///////////////////////////////////////////////////////////////

String evenIgnoreSpacesBrute(String s) {

  String result = "";

  int charIndex = 0;

  for (int i = 0; i < s.length; i++) {

    result += s[i];

    if (s[i] != ' ') {

      if (charIndex.isEven) {// same ad for ODD, just change to isOdd
        result += "*";
      }

      charIndex++;
    }
  }

  return result;
}



///////////////////////////////////////////////////////////////
// 2️⃣ OPTIMIZED APPROACH → O(n)
//
// Uses StringBuffer to avoid repeated
// string creation.
///////////////////////////////////////////////////////////////

String evenIgnoreSpacesOptimal(String s) {

  StringBuffer sb = StringBuffer();

  int charIndex = 0;

  for (int i = 0; i < s.length; i++) {

    sb.write(s[i]);

    if (s[i] != ' ') {

      if (charIndex.isEven) {// same ad for ODD, just change to isOdd
        sb.write("*");
      }

      charIndex++;
    }
  }

  return sb.toString();
}

