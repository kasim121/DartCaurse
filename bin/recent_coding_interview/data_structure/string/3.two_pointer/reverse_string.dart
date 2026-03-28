// File: reverse_string_interview.dart

// PATTERN:
// 1. Brute Force (String Concatenation)
// 2. String Traversal (StringBuffer)
// 3. Two Pointer (Opposite Direction) ⭐

// PROBLEM:
// Reverse a string.
//
// Example:
// "hello" → "olleh"

void main() {
  String input = "hello";

  print("Input        : $input");
  print("Brute Force  : ${reverseBruteForce(input)}");
  print("Buffer       : ${reverseBuffer(input)}");
  print("Two Pointer  : ${reverseTwoPointer(input)}");
}

// ============================================================
// 🎯 INTERVIEW FLOW
// ============================================================

// 1️⃣ Understanding:
// "We need to reverse the string."

// 2️⃣ Brute Force:
// "Use concatenation → O(n²)"

// 3️⃣ Better:
// "Use StringBuffer → O(n)"

// 4️⃣ Optimal ⭐:
// "Use two pointer swapping → O(n), clean approach"


// ============================================================
// 1️⃣ BRUTE FORCE
// Pattern: String Concatenation
// Time: O(n²)
// ============================================================

String reverseBruteForce(String s) {
  String result = "";

  for (int i = s.length - 1; i >= 0; i--) {
    result += s[i];
  }

  return result;
}


// ============================================================
// 2️⃣ BETTER
// Pattern: String Traversal
// Time: O(n)
// ============================================================

String reverseBuffer(String s) {
  StringBuffer sb = StringBuffer();

  for (int i = s.length - 1; i >= 0; i--) {
    sb.write(s[i]);
  }

  return sb.toString();
}


// ============================================================
// 3️⃣ OPTIMAL ⭐
// Pattern: Two Pointer
// Time: O(n)
// ============================================================

String reverseTwoPointer(String s) {
  List<String> chars = s.split("");

  int left = 0;
  int right = chars.length - 1;

  while (left < right) {
    String temp = chars[left];
    chars[left] = chars[right];
    chars[right] = temp;

    left++;
    right--;
  }

  return chars.join("");
}