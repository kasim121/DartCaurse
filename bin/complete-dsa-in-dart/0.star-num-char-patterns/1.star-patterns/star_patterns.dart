/*
=======================================================
  STAR PATTERNS — Complete Master File
  Dart Interview Style:
  - NO import needed  (print is built-in)
  - NO stdout.write
  - Build row as String, then print(row) once per line
  - Use += for string concat
=======================================================
  RULES TO REMEMBER:
  - outer loop  i = rows
  - inner loop  j = columns
  - spaces      = n - i       → center / align
  - stars       = 2 * i - 1   → pyramid
  - hollow      = only borders: i==1 || i==n || j==1 || j==n
=======================================================
*/

void main() {
  int n = 5;

  // ============================================================
  // 1. Right Triangle (Increasing)
  // *
  // * *
  // * * *
  // Formula: columns j runs 1 → i
  // ============================================================
  print('\n--- 1. Right Triangle (Increasing) ---');
  for (int i = 1; i <= n; i++) {
    String row = '';
    for (int j = 1; j <= i; j++) {
      row += '* ';
    }
    print(row);
  }

  // ============================================================
  // 2. Right Triangle (Decreasing)
  // * * * * *
  // * * * *
  // * * *
  // Formula: i starts from n → 1
  // ============================================================
  print('\n--- 2. Right Triangle (Decreasing) ---');
  for (int i = n; i >= 1; i--) {
    String row = '';
    for (int j = 1; j <= i; j++) {
      row += '* ';
    }
    print(row);
  }

  // ============================================================
  // 3. Left Triangle Right-Aligned (Increasing)
  //         *
  //       * *
  //     * * *
  // Formula: spaces = n - i, then stars = i
  // ============================================================
  print('\n--- 3. Left Triangle Right-Aligned (Increasing) ---');
  for (int i = 1; i <= n; i++) {
    String row = '';
    for (int j = i; j < n; j++) {
      row += '  ';
    }
    for (int j = 1; j <= i; j++) {
      row += '* ';
    }
    print(row);
  }

  // ============================================================
  // 4. Left Triangle Right-Aligned (Decreasing)
  // * * * * *
  //   * * * *
  //     * * *
  // Formula: spaces increase as i decreases
  // ============================================================
  print('\n--- 4. Left Triangle Right-Aligned (Decreasing) ---');
  for (int i = n; i >= 1; i--) {
    String row = '';
    for (int j = i; j < n; j++) {
      row += '  ';
    }
    for (int j = 1; j <= i; j++) {
      row += '* ';
    }
    print(row);
  }

  // ============================================================
  // 5. Full Pyramid (Centered)
  //     *
  //    ***
  //   *****
  // Formula: spaces = n - i, stars = 2*i - 1
  // ============================================================
  print('\n--- 5. Full Pyramid ---');
  for (int i = 1; i <= n; i++) {
    String row = '';
    for (int j = i; j < n; j++) {
      row += ' ';
    }
    for (int j = 1; j <= (2 * i - 1); j++) {
      row += '*';
    }
    print(row);
  }

  // ============================================================
  // 6. Inverted Full Pyramid
  // *********
  //  *******
  //   *****
  // Formula: same as pyramid but i goes n → 1
  // ============================================================
  print('\n--- 6. Inverted Full Pyramid ---');
  for (int i = n; i >= 1; i--) {
    String row = '';
    for (int j = i; j < n; j++) {
      row += ' ';
    }
    for (int j = 1; j <= (2 * i - 1); j++) {
      row += '*';
    }
    print(row);
  }

  // ============================================================
  // 7. Hollow Pyramid
  //     *
  //    * *
  //   *   *
  // *********
  // Formula: * only at j==1, j==(2*i-1), or last row (i==n)
  // ============================================================
  print('\n--- 7. Hollow Pyramid ---');
  for (int i = 1; i <= n; i++) {
    String row = '';
    for (int j = i; j < n; j++) {
      row += ' ';
    }
    for (int j = 1; j <= (2 * i - 1); j++) {
      if (j == 1 || j == (2 * i - 1) || i == n) {
        row += '*';
      } else {
        row += ' ';
      }
    }
    print(row);
  }

  // ============================================================
  // 8. Diamond
  //     *
  //    ***
  //   *****
  //    ***
  //     *
  // Formula: upper = pyramid (i:1→n), lower = pyramid (i:n-1→1)
  // ============================================================
  print('\n--- 8. Diamond ---');
  for (int i = 1; i <= n; i++) {        // upper half
    String row = '';
    for (int j = i; j < n; j++) {
      row += ' ';
    }
    for (int j = 1; j <= (2 * i - 1); j++) {
      row += '*';
    }
    print(row);
  }
  for (int i = n - 1; i >= 1; i--) {   // lower half
    String row = '';
    for (int j = i; j < n; j++) {
      row += ' ';
    }
    for (int j = 1; j <= (2 * i - 1); j++) {
      row += '*';
    }
    print(row);
  }

  // ============================================================
  // 9. Hollow Diamond
  //     *
  //    * *
  //   *   *
  //    * *
  //     *
  // Formula: only borders of each row
  // ============================================================
  print('\n--- 9. Hollow Diamond ---');
  for (int i = 1; i <= n; i++) {        // upper half
    String row = '';
    for (int j = i; j < n; j++) {
      row += ' ';
    }
    for (int j = 1; j <= (2 * i - 1); j++) {
      if (j == 1 || j == (2 * i - 1)) {
        row += '*';
      } else {
        row += ' ';
      }
    }
    print(row);
  }
  for (int i = n - 1; i >= 1; i--) {   // lower half
    String row = '';
    for (int j = i; j < n; j++) {
      row += ' ';
    }
    for (int j = 1; j <= (2 * i - 1); j++) {
      if (j == 1 || j == (2 * i - 1)) {
        row += '*';
      } else {
        row += ' ';
      }
    }
    print(row);
  }

  // ============================================================
  // 10. Butterfly
  // *         *
  // **       **
  // *********
  // Formula: left(i) + spaces(2*(n-i)) + right(i)
  // ============================================================
  print('\n--- 10. Butterfly ---');
  for (int i = 1; i <= n; i++) {        // upper half
    String row = '';
    for (int j = 1; j <= i; j++) {
      row += '*';
    }
    for (int j = 1; j <= 2 * (n - i); j++) {
      row += ' ';
    }
    for (int j = 1; j <= i; j++) {
      row += '*';
    }
    print(row);
  }
  for (int i = n - 1; i >= 1; i--) {   // lower half
    String row = '';
    for (int j = 1; j <= i; j++) {
      row += '*';
    }
    for (int j = 1; j <= 2 * (n - i); j++) {
      row += ' ';
    }
    for (int j = 1; j <= i; j++) {
      row += '*';
    }
    print(row);
  }

  // ============================================================
  // 11. Hollow Square
  // * * * * *
  // *       *
  // *       *
  // * * * * *
  // Formula: * only at borders i==1, i==n, j==1, j==n
  // ============================================================
  print('\n--- 11. Hollow Square ---');
  for (int i = 1; i <= n; i++) {
    String row = '';
    for (int j = 1; j <= n; j++) {
      if (i == 1 || i == n || j == 1 || j == n) {
        row += '* ';
      } else {
        row += '  ';
      }
    }
    print(row);
  }

  // ============================================================
  // 12. Solid Square
  // * * * * *
  // * * * * *
  // Formula: * for every cell
  // ============================================================
  print('\n--- 12. Solid Square ---');
  for (int i = 1; i <= n; i++) {
    String row = '';
    for (int j = 1; j <= n; j++) {
      row += '* ';
    }
    print(row);
  }

  // ============================================================
  // 13. Cross / Plus Pattern
  //     *
  // * * * * *
  //     *
  // Formula: * if i==mid OR j==mid
  // ============================================================
  print('\n--- 13. Cross (Plus) Pattern ---');
  int mid = n ~/ 2;
  for (int i = 0; i < n; i++) {
    String row = '';
    for (int j = 0; j < n; j++) {
      if (i == mid || j == mid) {
        row += '* ';
      } else {
        row += '  ';
      }
    }
    print(row);
  }

  // ============================================================
  // 14. Hourglass
  // *********
  //  *******
  //     *
  //  *******
  // *********
  // Formula: inverted pyramid top + pyramid bottom
  // ============================================================
  print('\n--- 14. Hourglass ---');
  for (int i = n; i >= 1; i--) {        // top half
    String row = '';
    for (int j = i; j < n; j++) {
      row += ' ';
    }
    for (int j = 1; j <= (2 * i - 1); j++) {
      row += '*';
    }
    print(row);
  }
  for (int i = 2; i <= n; i++) {        // bottom half
    String row = '';
    for (int j = i; j < n; j++) {
      row += ' ';
    }
    for (int j = 1; j <= (2 * i - 1); j++) {
      row += '*';
    }
    print(row);
  }

  // ============================================================
  // 15. Zigzag Pattern (3 rows)
  // Formula: position depends on row + column % 4
  // ============================================================
  print('\n--- 15. Zigzag Pattern ---');
  for (int i = 1; i <= 3; i++) {
    String row = '';
    for (int j = 1; j <= n * 2; j++) {
      if ((i == 1 && j % 4 == 1) ||
          (i == 2 && j % 2 == 0) ||
          (i == 3 && j % 4 == 3)) {
        row += '* ';
      } else {
        row += '  ';
      }
    }
    print(row);
  }
}

/*
=======================================================
  CHEAT SHEET
=======================================================
  spaces before   = n - i
  stars in row    = 2 * i - 1         (pyramid)
  hollow border   = i==1 || i==n || j==1 || j==n
  diamond upper   = pyramid  (i: 1 → n)
  diamond lower   = pyramid  (i: n-1 → 1)
  butterfly       = left(i) + spaces(2*(n-i)) + right(i)
  hourglass       = inverted pyramid + pyramid (skip row 1)

  Dart interview style:
    String row = '';
    row += '...';    // build in inner loop
    print(row);      // print once per outer loop
=======================================================
*/
