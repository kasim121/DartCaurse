void main() {
  // ===============================
  // Pre-Increment Operator (++)
  // Name: Increment
  // Concept: Increases value by 1 BEFORE use
  // Input: a = 5
  // ===============================
  int a = 5;
  print(++a); // Output: 6

  // ===============================
  // Post-Decrement Operator (--)
  // Name: Decrement
  // Concept: Uses value first, THEN decreases by 1
  // Input: b = 5
  // ===============================
  int b = 5;
  print(b--); // Output: 5
  // b becomes 4 after this line

  // ===============================
  // Unary Plus Operator (+)
  // Name: Unary Plus
  // Concept: Returns value as-is (no change)
  // Input: c = 10
  // ===============================
  int c = 10;
  print(c); // Output: 10

  // ===============================
  // Unary Minus Operator (-)
  // Name: Unary Minus
  // Concept: Negates the value (changes sign)
  // Input: d = 10
  // ===============================
  int d = 10;
  print(-d); // Output: -10

  // ===============================
  // Logical NOT Operator (!)
  // Name: Logical NOT
  // Concept: Flips boolean value
  // Input: flag = true
  // ===============================
  bool flag = true;
  print(!flag); // Output: false

  // Bitwise NOT Operator (~)
  // Name: Bitwise NOT
  // Concept: Flips all bits using two’s complement
  // Input: e = 5

  int e = 5;

  // Step1: Binary representation of 5
  // 5  = 00000101
  // (shown in 8-bit for understanding)

  // Step2: Apply Bitwise NOT (~)
  // ~00000101
  // -----------
  //  11111010

  // Step3: MSB is 1 → number is negative (two’s complement)

  // Step4: Find magnitude
  // Invert bits again:
  // 11111010 → 00000101
  // Add 1:
  // 00000101 + 1 = 00000110

  // Step5: Convert to decimal
  // 00000110 = 6

  // Step6: Apply negative sign
  // Result = -6

  print(~e); // Output:-6
  //~n = -(n + 1)
  //~5 = -(5 + 1) = -6
}
