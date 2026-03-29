// File: add_asterisk_interview.dart

// PATTERN:
// 1. Brute Force (String Concatenation)
// 2. String Traversal + StringBuffer ⭐ (Optimal)
// 3. Functional Traversal (Map + Join)

// PROBLEM:
// Add '*' after characters at EVEN / ODD indices.
//
// Example:
// Input: "hello"
// Even → h*e l*l o*
// Odd  → h e*l l*o

void main() {
  String input = "hello world";

  print("Input               : $input");
  print("Even (Brute)        : ${addAsteriskEvenBrute(input)}");
  print("Odd  (Buffer)       : ${addAsteriskOddBuffer(input)}");
  print("Even (Functional)   : ${addAsteriskEven(input)}");
  print("Odd  (Functional)   : ${addAsteriskOdd(input)}");
  print("Even (IgnoreSpace)  : ${addAsteriskEvenIgnoreSpaces(input)}");
}

// ============================================================
// 🎯 INTERVIEW FLOW (WHAT TO SAY)
// ============================================================

// 1️⃣ Understanding:
// "We traverse the string and add '*' based on index."

// 2️⃣ Brute Force:
// "Use string concatenation → O(n²)"

// 3️⃣ Optimal ⭐:
// "Use StringBuffer for efficient string building → O(n)"

// 4️⃣ Alternative:
// "Functional style using map + join"


// ============================================================
// 1️⃣ BRUTE FORCE
// Pattern: String Concatenation
// Time: O(n²)
// ============================================================

String addAsteriskEvenBrute(String s) {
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


// ============================================================
// 2️⃣ OPTIMAL ⭐
// Pattern: String Traversal (Simulation)
// Time: O(n)
// ============================================================

String addAsteriskOddBuffer(String s) {
  StringBuffer buffer = StringBuffer();

  for (int i = 0; i < s.length; i++) {
    buffer.write(s[i]);

    if (i.isOdd) {
      buffer.write("*");
    }
  }

  return buffer.toString();
}


// ============================================================
// 3️⃣ FUNCTIONAL STYLE
// Pattern: Functional Traversal
// ============================================================

String addAsteriskEven(String s) {
  return s
      .split("")
      .asMap()
      .entries
      .map((e) => e.key.isEven ? "${e.value}*" : e.value)
      .join();
}

String addAsteriskOdd(String s) {
  return s
      .split("")
      .asMap()
      .entries
      .map((e) => e.key.isOdd ? "${e.value}*" : e.value)
      .join();
}


// ============================================================
// 4️⃣ OPTIONAL (IGNORE SPACES)
// ============================================================

String addAsteriskEvenIgnoreSpaces(String s) {
  StringBuffer buffer = StringBuffer();
  int charIndex = 0;

  for (int i = 0; i < s.length; i++) {
    buffer.write(s[i]);

    if (s[i] != ' ') {
      if (charIndex.isEven) {
        buffer.write("*");
      }
      charIndex++;
    }
  }

  return buffer.toString();
}