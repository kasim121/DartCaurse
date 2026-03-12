/*
=======================================================
  NUMBER PATTERNS — Complete Master File
  Dart Interview Style:
  - NO import needed  (print is built-in)
  - NO stdout.write
  - Build row as String, then print(row) once per line
  - Use += for string concat
=======================================================
  RULES TO REMEMBER:
  - outer loop  i = rows
  - inner loop  j = columns
  - Floyd num   = running counter (num++)
  - Pascal      = binomial coefficient val = val*(i-j)/(j+1)
  - Palindrome  = left (j: 1→i) + right (j: i-1→1)
=======================================================
*/

void main() {
  int n = 5;

  // ============================================================
  // 1. Simple Number Triangle (Increasing columns)
  // 1
  // 1 2
  // 1 2 3
  // 1 2 3 4
  // 1 2 3 4 5
  // ------------------------------------------------------------
  // Formula: columns j runs 1 → i, print j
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
  // 1 2 3 4 5
  // 1 2 3 4
  // 1 2 3
  // 1 2
  // 1
  // ------------------------------------------------------------
  // Formula: columns j runs 1 → (n - i + 1)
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
  // 1
  // 2 2
  // 3 3 3
  // 4 4 4 4
  // 5 5 5 5 5
  // ------------------------------------------------------------
  // Formula: print i for each column in row i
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
  // 1
  // 2 3
  // 4 5 6
  // 7 8 9 10
  // 11 12 13 14 15
  // ------------------------------------------------------------
  // Formula: running counter num++ printed in each cell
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
  // 5. Palindromic Number Pyramid
  //     1
  //    121
  //   12321
  //  1234321
  // 123454321
  // ------------------------------------------------------------
  // Formula: left (j: 1→i) + right (j: i-1→1), centered with spaces
  // ============================================================
  print('\n--- 5. Palindromic Number Pyramid ---');
  for (int i = 1; i <= n; i++) {
    String row = '';
    for (int j = i; j < n; j++) {
      row += ' ';                        // leading spaces
    }
    for (int j = 1; j <= i; j++) {
      row += '$j';                       // left side
    }
    for (int j = i - 1; j >= 1; j--) {
      row += '$j';                       // right side
    }
    print(row);
  }

  // ============================================================
  // 6. Pascal's Triangle
  //     1
  //    1 1
  //   1 2 1
  //  1 3 3 1
  // 1 4 6 4 1
  // ------------------------------------------------------------
  // Formula: val = val * (i - j) / (j + 1)  → binomial coefficient
  // ============================================================
  print("\n--- 6. Pascal's Triangle ---");
  for (int i = 0; i < n; i++) {
    String row = '';
    for (int j = i; j < n; j++) {
      row += ' ';                        // leading spaces
    }
    int val = 1;
    for (int j = 0; j <= i; j++) {
      row += '$val ';
      val = val * (i - j) ~/ (j + 1);
    }
    print(row);
  }

  // ============================================================
  // 7. Number Pyramid (Centered)
  //     1
  //    2 2
  //   3 3 3
  //  4 4 4 4
  // 5 5 5 5 5
  // ------------------------------------------------------------
  // Formula: spaces = n - i, then print i repeated (2*i-1) times
  // ============================================================
  print('\n--- 7. Number Pyramid (Centered) ---');
  for (int i = 1; i <= n; i++) {
    String row = '';
    for (int j = i; j < n; j++) {
      row += ' ';                        // leading spaces
    }
    for (int j = 1; j <= (2 * i - 1); j++) {
      row += '$i ';
    }
    print(row);
  }

  // ============================================================
  // 8. Number Diamond
  //     1
  //    2 2
  //   3 3 3
  //    2 2
  //     1
  // ------------------------------------------------------------
  // Formula: upper = pyramid, lower = inverted pyramid
  // ============================================================
  print('\n--- 8. Number Diamond ---');
  for (int i = 1; i <= n; i++) {        // upper half
    String row = '';
    for (int j = i; j < n; j++) {
      row += ' ';
    }
    for (int j = 1; j <= (2 * i - 1); j++) {
      row += '$i ';
    }
    print(row);
  }
  for (int i = n - 1; i >= 1; i--) {   // lower half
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
  // 9. Mirrored Number Triangle
  // 1 2 3 4 5
  //   1 2 3 4
  //     1 2 3
  //       1 2
  //         1
  // ------------------------------------------------------------
  // Formula: spaces = i - 1, then columns j: 1 → (n - i + 1)
  // ============================================================
  print('\n--- 9. Mirrored Number Triangle ---');
  for (int i = 1; i <= n; i++) {
    String row = '';
    for (int j = 1; j < i; j++) {
      row += '  ';                       // leading spaces
    }
    for (int j = 1; j <= n - i + 1; j++) {
      row += '$j ';
    }
    print(row);
  }

  // ============================================================
  // 10. Multiplication Table Triangle
  // 1
  // 2 4
  // 3 6 9
  // 4 8 12 16
  // 5 10 15 20 25
  // ------------------------------------------------------------
  // Formula: cell value = i * j
  // ============================================================
  print('\n--- 10. Multiplication Table Triangle ---');
  for (int i = 1; i <= n; i++) {
    String row = '';
    for (int j = 1; j <= i; j++) {
      row += '${i * j} ';
    }
    print(row);
  }

  // ============================================================
  // 11. Binary Triangle (0s and 1s)
  // 1
  // 0 1
  // 1 0 1
  // 0 1 0 1
  // 1 0 1 0 1
  // ------------------------------------------------------------
  // Formula: (i + j) % 2 determines 0 or 1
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
  // 12. Concentric Square Numbers
  // 5 5 5 5 5
  // 5 4 4 4 5
  // 5 4 3 4 5
  // 5 4 4 4 5
  // 5 5 5 5 5
  // ------------------------------------------------------------
  // Formula: value = min(top, bottom, left, right) distance from edge
  // ============================================================
  print('\n--- 12. Concentric Square ---');
  for (int i = 1; i <= n; i++) {
    String row = '';
    for (int j = 1; j <= n; j++) {
      int top    = i;
      int bottom = n - i + 1;
      int left   = j;
      int right  = n - j + 1;
      int minVal = top < bottom ? top : bottom;
      if (left  < minVal) minVal = left;
      if (right < minVal) minVal = right;
      row += '$minVal ';
    }
    print(row);
  }

  // ============================================================
  // 13. Number Border Square
  // 1 1 1 1 1
  // 2       2
  // 3       3
  // 4       4
  // 5 5 5 5 5
  // ------------------------------------------------------------
  // Formula: print i at borders only
  // ============================================================
  print('\n--- 13. Number Border Square ---');
  for (int i = 1; i <= n; i++) {
    String row = '';
    for (int j = 1; j <= n; j++) {
      if (i == 1 || i == n || j == 1 || j == n) {
        row += '$i ';
      } else {
        row += '  ';
      }
    }
    print(row);
  }

  // ============================================================
  // 14. Row-wise Odd Numbers
  // 1
  // 3 5
  // 7 9 11
  // 13 15 17 19
  // 21 23 25 27 29
  // ------------------------------------------------------------
  // Formula: running odd number (oddNum += 2)
  // ============================================================
  print('\n--- 14. Row-wise Odd Numbers ---');
  int oddNum = 1;
  for (int i = 1; i <= n; i++) {
    String row = '';
    for (int j = 1; j <= i; j++) {
      row += '$oddNum ';
      oddNum += 2;
    }
    print(row);
  }

  // ============================================================
  // 15. Decreasing Count Pattern
  // 5 5 5 5 5
  // 4 4 4 4
  // 3 3 3
  // 2 2
  // 1
  // ------------------------------------------------------------
  // Formula: outer i goes n→1, inner j goes 1→i, print i
  // ============================================================
  print('\n--- 15. Decreasing Count Pattern ---');
  for (int i = n; i >= 1; i--) {
    String row = '';
    for (int j = 1; j <= i; j++) {
      row += '$i ';
    }
    print(row);
  }
}

/*
=======================================================
  CHEAT SHEET
=======================================================
  Simple triangle       : print j  (j: 1→i)
  Repeat row            : print i  (j: 1→i)
  Floyd                 : num++ each cell
  Palindrome pyramid    : left(j++) + right(j--), centered
  Pascal                : val = val*(i-j)/(j+1)
  Concentric square     : min(top, bottom, left, right)
  Binary                : (i + j) % 2
  Multiplication        : i * j

  Dart interview style:
    String row = '';
    row += '$j ';    // build in inner loop
    print(row);      // print once per outer loop
=======================================================
*/
