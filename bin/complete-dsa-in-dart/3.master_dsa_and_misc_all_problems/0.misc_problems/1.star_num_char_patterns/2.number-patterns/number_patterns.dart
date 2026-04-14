/*
=======================================================
  NUMBER PATTERNS — With Output (Final Revision File)
=======================================================
*/

void main() {
  int n = 5;

  // ============================================================
  // 1. Simple Number Triangle
  // Output:
  // 1
  // 1 2
  // 1 2 3
  // 1 2 3 4
  // 1 2 3 4 5
  // ============================================================
  print('\n--- 1. Simple Number Triangle ---');
  for (int i = 1; i <= n; i++) {
    String row = '';
    for (int j = 1; j <= i; j++) {
      row += '$j ';
    }
    print(row);
  }

  // ============================================================
  // 2. Inverted Number Triangle
  // Output:
  // 1 2 3 4 5
  // 1 2 3 4
  // 1 2 3
  // 1 2
  // 1
  // ============================================================
  print('\n--- 2. Inverted Number Triangle ---');
  for (int i = 1; i <= n; i++) {
    String row = '';
    for (int j = 1; j <= n - i + 1; j++) {
      row += '$j ';
    }
    print(row);
  }

  // ============================================================
  // 3. Repeat Row Number
  // Output:
  // 1
  // 2 2
  // 3 3 3
  // 4 4 4 4
  // 5 5 5 5 5
  // ============================================================
  print('\n--- 3. Repeat Row Number ---');
  for (int i = 1; i <= n; i++) {
    String row = '';
    for (int j = 1; j <= i; j++) {
      row += '$i ';
    }
    print(row);
  }

  // ============================================================
  // 4. Floyd's Triangle
  // Output:
  // 1
  // 2 3
  // 4 5 6
  // 7 8 9 10
  // 11 12 13 14 15
  // ============================================================
  print("\n--- 4. Floyd's Triangle ---");
  int num = 1;
  for (int i = 1; i <= n; i++) {
    String row = '';
    for (int j = 1; j <= i; j++) {
      row += '$num ';
      num++;
    }
    print(row);
  }

  // ============================================================
  // 5. Multiplication Triangle
  // Output:
  // 1
  // 2 4
  // 3 6 9
  // 4 8 12 16
  // 5 10 15 20 25
  // ============================================================
  print('\n--- 5. Multiplication Triangle ---');
  for (int i = 1; i <= n; i++) {
    String row = '';
    for (int j = 1; j <= i; j++) {
      row += '${i * j} ';
    }
    print(row);
  }

  // ============================================================
  // 6. Number Pyramid
  // Output:
  //     1
  //    2 2
  //   3 3 3
  //  4 4 4 4
  // 5 5 5 5 5
  // ============================================================
  print('\n--- 6. Number Pyramid ---');
  for (int i = 1; i <= n; i++) {
    String row = '';
    for (int j = i; j < n; j++) {
      row += ' ';
    }
    for (int j = 1; j <= (2 * i - 1); j++) {
      row += '$i ';
    }
    print(row);
  }

  // ============================================================
  // 7. Number Diamond
  // Output:
  //     1
  //    2 2
  //   3 3 3
  //    2 2
  //     1
  // ============================================================
  print('\n--- 7. Number Diamond ---');
  for (int i = 1; i <= n; i++) {
    String row = '';
    for (int j = i; j < n; j++) {
      row += ' ';
    }
    for (int j = 1; j <= (2 * i - 1); j++) {
      row += '$i ';
    }
    print(row);
  }
  for (int i = n - 1; i >= 1; i--) {
    String row = '';
    for (int j = i; j < n; j++) {
      row += ' ';
    }
    for (int j = 1; j <= (2 * i - 1); j++) {
      row += '$i ';
    }
    print(row);
  }

  // ============================================================
  // 8. Mirrored Number Triangle
  // ============================================================
  print('\n--- 8. Mirrored Number Triangle ---');

  // ============================================================
  // 9. Palindromic Number Pyramid
  // Output:
  //     1
  //    121
  //   12321
  //  1234321
  // 123454321
  // ============================================================
  print('\n--- 9. Palindromic Number Pyramid ---');
  for (int i = 1; i <= n; i++) {
    String row = '';
    for (int j = i; j < n; j++) {
      row += ' ';
    }
    for (int j = 1; j <= i; j++) {
      row += '$j';
    }
    for (int j = i - 1; j >= 1; j--) {
      row += '$j';
    }
    print(row);
  }

  // ============================================================
  // 10. Pascal's Triangle
  // Output:
  //     1
  //    1 1
  //   1 2 1
  //  1 3 3 1
  // 1 4 6 4 1
  // ============================================================
  print("\n--- 10. Pascal's Triangle ---");
  for (int i = 0; i < n; i++) {
    String row = '';
    for (int j = i; j < n; j++) {
      row += ' ';
    }
    int val = 1;
    for (int j = 0; j <= i; j++) {
      row += '$val ';
      val = val * (i - j) ~/ (j + 1);
    }
    print(row);
  }

  // ============================================================
  // 11. Binary Triangle
  // Output:
  // 1
  // 0 1
  // 1 0 1
  // 0 1 0 1
  // 1 0 1 0 1
  // ============================================================
  print('\n--- 11. Binary Triangle ---');
  for (int i = 1; i <= n; i++) {
    String row = '';
    for (int j = 1; j <= i; j++) {
      row += '${(i + j) % 2} ';
    }
    print(row);
  }

  // ============================================================
  // 12. Concentric Square
  // Output:
  // 1 1 1 1 1
  // 1 2 2 2 1
  // 1 2 3 2 1
  // 1 2 2 2 1
  // 1 1 1 1 1
  // ============================================================
  print('\n--- 12. Concentric Square ---');
  for (int i = 1; i <= n; i++) {
    String row = '';
    for (int j = 1; j <= n; j++) {
      int val = i < j ? i : j;
      int val2 = n - i + 1 < val ? n - i + 1 : val;
      int val3 = n - j + 1 < val2 ? n - j + 1 : val2;
      row += '$val3 ';
    }
    print(row);
  }

  // ============================================================
  // 15. Decreasing Pattern
  // Output:
  // 5 5 5 5 5
  // 4 4 4 4
  // 3 3 3
  // 2 2
  // 1
  // ============================================================
  print('\n--- 15. Decreasing Pattern ---');
  for (int i = n; i >= 1; i--) {
    String row = '';
    for (int j = 1; j <= i; j++) {
      row += '$i ';
    }
    print(row);
  }
}