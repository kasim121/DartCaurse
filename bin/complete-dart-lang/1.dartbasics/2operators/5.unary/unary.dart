void main() {
  /*
  =========================================
  UNARY OPERATORS IN DART
  Pre / Post Increment & Decrement
  With REAL SCENARIOS
  =========================================
  */

  // ===============================
  // 1. Pre-Increment (++a)
  // Concept: Increment BEFORE use
  // ===============================
  int a = 5;
  print(++a); // 6
  // a is now 6


  // ===============================
  // 2. Pre-Decrement (--h)
  // Concept: Decrement BEFORE use
  // ===============================
  int h = 5;
  print(--h); // 4
  // h is now 4


  // ===============================
  // 3. Post-Decrement (b--)
  // Concept: Use value first, THEN decrement
  // ===============================
  int b = 5;
  print(b--); // 5
  // b becomes 4


  // ===============================
  // 4. Post-Increment (k++)
  // Concept: Use value first, THEN increment
  // ===============================
  int k = 5;
  print(k++); // 5
  // k becomes 6


  // ===============================
  // 5. Unary Plus (+)
  // Concept: No change to value
  // ===============================
  int c = 10;
  print(c); // 10


  // ===============================
  // 6. Unary Minus (-)
  // Concept: Negates the value
  // ===============================
  int d = 10;
  print(-d); // -10


  // ===============================
  // 7. Logical NOT (!)
  // Concept: Flips boolean value
  // ===============================
  bool flag = true;
  print(!flag); // false


  // ===============================
  // 8. Bitwise NOT (~)
  // Concept: ~n = -(n + 1)
  // ===============================
  int e = 5;
  print(~e); // -6


  /*
  =========================================
  REAL-WORLD SCENARIOS
  =========================================
  */

  // ===============================
  // Scenario 1: Loop Condition (Pre preferred)
  // ===============================
  print('\nLoop with Pre-Increment:');
  int i = 0;
  while (++i <= 3) {
    print(i); // 1, 2, 3
  }


  // ===============================
  // Scenario 2: List Index Access (Post required)
  // ===============================
  print('\nList access with Post-Increment:');
  List<int> nums = [10, 20, 30];
  int index = 0;
  print(nums[index++]); // 10
  print(nums[index++]); // 20
  print(nums[index++]); // 30


  // ===============================
  // Scenario 3: Expression Trap (Avoid in practice)
  // ===============================
  int x = 5;
  int y = x++ + ++x;
  print('\nExpression result: $y'); // 12
  // x++ → use 5, x = 6
  // ++x → x = 7, use 7
  // 5 + 7 = 12


  // ===============================
  // Scenario 4: Counter Update (Pre preferred)
  // ===============================
  int count = 0;
  ++count;
  ++count;
  print('\nCounter value: $count'); // 2


  // ===============================
  // Scenario 5: Passing Value to Function (Post useful)
  // ===============================
  int p = 5;
  printValue(p++); // prints 5
  print('p after function call: $p'); // 6
}


// Helper function for scenario 5
void printValue(int x) {
  print('Function received: $x');
}
