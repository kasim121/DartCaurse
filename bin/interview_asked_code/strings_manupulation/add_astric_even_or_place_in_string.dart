/*
====================================================
📘 PROBLEM: Add '*' After Characters at Even / Odd Indices
====================================================

Given a string s, perform the following:

1️⃣ Add '*' after every EVEN index character
2️⃣ Add '*' after every ODD index character

Indexing is 0-based.
Spaces are counted as characters unless stated otherwise.

----------------------------------------------------
🧪 Example
----------------------------------------------------
Input:  "hello world"

Indices:
Index : 0 1 2 3 4 5 6 7 8 9 10
Char  : h e l l o _ w o r l d

Even  -> h*e l*l o* w*o r*l d*
Odd   -> h e*l l*o  w o*r l*d
----------------------------------------------------
*/

/////////////////////////////////////////////////////
// 🟥 APPROACH 1: BRUTE FORCE (NOT RECOMMENDED)
/////////////////////////////////////////////////////
String addAsteriskEvenBrute(String s) {
  String result = "";

  for (int i = 0; i < s.length; i++) {
    if (i.isEven) {
      result += "${s[i]}*"; // creates new string each time
    } else {
      result += s[i];
    }
  }

  return result;
}

/*
Time Complexity: O(n²)
Space Complexity: O(n)
Verdict: ❌ Avoid in interviews
*/

/////////////////////////////////////////////////////
// 🟩 APPROACH 2: USING StringBuffer (OPTIMAL)
/////////////////////////////////////////////////////
String addAsteriskOddBuffer(String s) {
  /*
  StringBuffer is used to efficiently build a string
  by adding text step-by-step without creating new
  String objects on every append.
  */

  StringBuffer buffer = StringBuffer();

  // write(value) → adds text to the buffer
  // Example:
  // buffer.write("Hello");
  // buffer.write(" World");
  // Result: "Hello World"

  // writeln(value) → adds text + new line
  // Example:
  // buffer.writeln("Line 1");
  // buffer.writeln("Line 2");
  // Result:
  // Line 1
  // Line 2

  // writeAll(iterable, [separator]) → adds multiple values
  // Example:
  // buffer.writeAll(["A", "B", "C"], ", ");
  // Result: "A, B, C"

  // clear() → removes all content
  // Example:
  // buffer.clear();
  // Result: ""

  // toString() → converts buffer to String
  // Example:
  // buffer.write("Dart");
  // String result = buffer.toString();
  // Result: "Dart"

  // isEmpty → checks if buffer is empty
  // Example:
  // bool empty = buffer.isEmpty;
  // Result: false

  // length → returns number of characters
  // Example:
  // int len = buffer.length;
  // Result: 4

  for (int i = 0; i < s.length; i++) {
    buffer.write(s[i]);

    if (i.isOdd) {
      buffer.write("*");
    }
  }

  return buffer.toString();
}

/*
Time Complexity: O(n)
Space Complexity: O(n)
Verdict: ✅ Interview-safe
*/

/////////////////////////////////////////////////////
// ⭐ APPROACH 3: FUNCTIONAL STYLE (CLEAN & MODERN)
/////////////////////////////////////////////////////

// Add "*" after every EVEN index character
String addAsteriskEven(String s) {
  return s
      .split("") // Convert string to list of characters
      .asMap() // Map index → character
      .entries
      .map((e) => e.key.isEven ? "${e.value}*" : e.value)
      .join();
}

// Add "*" after every ODD index character
String addAsteriskOdd(String s) {
  return s
      .split("")
      .asMap()
      .entries
      .map((e) => e.key.isOdd ? "${e.value}*" : e.value)
      .join();
}

/*
Time Complexity: O(n)
Space Complexity: O(n)
Verdict: ⭐ BEST (Readable + Functional)
*/

/////////////////////////////////////////////////////
// 🟦 OPTIONAL: IGNORE SPACES WHILE INDEXING
/////////////////////////////////////////////////////
String addAsteriskEvenIgnoreSpaces(String s) {
  StringBuffer buffer = StringBuffer();
  int charIndex = 0; // counts only non-space characters

  for (int i = 0; i < s.length; i++) {
    buffer.write(s[i]);

    // Ignore spaces while calculating even/odd index
    if (s[i] != ' ') {
      if (charIndex.isEven) {
        buffer.write("*");
      }
      charIndex++;
    }
  }

  return buffer.toString();
}

/////////////////////////////////////////////////////
// 🔍 MAIN METHOD (TEST CASES)
/////////////////////////////////////////////////////
void main() {
  String input = "hello world";

  print("Input                 : $input");
  print("Even (*) Brute         : ${addAsteriskEvenBrute(input)}");
  print("Odd  (*) Buffer        : ${addAsteriskOddBuffer(input)}");
  print("Even (*) Functional    : ${addAsteriskEven(input)}");
  print("Odd  (*) Functional    : ${addAsteriskOdd(input)}");
  print("Even (*) Ignore Spaces : ${addAsteriskEvenIgnoreSpaces(input)}");
}
