/*
=======================================================
  CHARACTER PATTERNS — Complete Master File
  Dart Interview Style:
  - NO import needed  (print is built-in)
  - NO stdout.write   (not idiomatic Dart)
  - NO String.fromCharCode
  - Build row as String, then print(row) once per line
  - Use += for string concat (cleaner)
  - Use const alpha lookup instead of ASCII math
=======================================================
  RULES TO REMEMBER:
  - alpha        = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ'
  - alpha[j]     → sequential  (A, B, C ...)
  - alpha[25-j]  → reverse     (Z, Y, X ...)
  - alpha[i]     → row letter  (same char per row)
  - Palindrome   : left (j: 0→i) + right (j: i-1→0)
  - alphaL       = 'abcdefghijklmnopqrstuvwxyz' (lowercase)
=======================================================
*/

void main() {
  int n = 5;
  const String alpha  = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ';
  const String alphaL = 'abcdefghijklmnopqrstuvwxyz';

  // ============================================================
  // 1. Alphabet Right Triangle
  // A
  // A B
  // A B C
  // Formula: alpha[j] for j: 0 → i-1
  // ============================================================
  print('\n--- 1. Alphabet Right Triangle ---');
  for (int i = 1; i <= n; i++) {
    String row = '';
    for (int j = 0; j < i; j++) {
      row += '${alpha[j]} ';
    }
    print(row);
  }

  // ============================================================
  // 2. Inverted Alphabet Triangle
  // A B C D E
  // A B C D
  // A B C
  // Formula: columns decrease each row
  // ============================================================
  print('\n--- 2. Inverted Alphabet Triangle ---');
  for (int i = n; i >= 1; i--) {
    String row = '';
    for (int j = 0; j < i; j++) {
      row += '${alpha[j]} ';
    }
    print(row);
  }

  // ============================================================
  // 3. Repeat Row Alphabet
  // A
  // B B
  // C C C
  // Formula: alpha[i] repeated i+1 times
  // ============================================================
  print('\n--- 3. Repeat Row Alphabet ---');
  for (int i = 0; i < n; i++) {
    String row = '';
    for (int j = 0; j <= i; j++) {
      row += '${alpha[i]} ';
    }
    print(row);
  }

  // ============================================================
  // 4. Inverted Repeat Row Alphabet
  // E E E E E
  // D D D D
  // C C C
  // Formula: reversed row alphabet
  // ============================================================
  print('\n--- 4. Inverted Repeat Row Alphabet ---');
  for (int i = n - 1; i >= 0; i--) {
    String row = '';
    for (int j = 0; j <= i; j++) {
      row += '${alpha[i]} ';
    }
    print(row);
  }

  // ============================================================
  // 5. Right-Aligned Alphabet Triangle
  //         A
  //       A B
  //     A B C
  // Formula: spaces = n - i, then alpha[j]
  // ============================================================
  print('\n--- 5. Right-Aligned Alphabet Triangle ---');
  for (int i = 1; i <= n; i++) {
    String row = '';
    for (int j = i; j < n; j++) {
      row += '  ';
    }
    for (int j = 0; j < i; j++) {
      row += '${alpha[j]} ';
    }
    print(row);
  }

  // ============================================================
  // 6. Palindromic Alphabet Pyramid
  //     A
  //    ABA
  //   ABCBA
  // Formula: left(j: 0→i) + right(j: i-1→0), centered
  // ============================================================
  print('\n--- 6. Palindromic Alphabet Pyramid ---');
  for (int i = 0; i < n; i++) {
    String row = '';
    for (int j = i; j < n - 1; j++) {
      row += ' ';
    }
    for (int j = 0; j <= i; j++) {
      row += alpha[j];
    }
    for (int j = i - 1; j >= 0; j--) {
      row += alpha[j];
    }
    print(row);
  }

  // ============================================================
  // 7. Reverse Alphabet Triangle (Z Y X ...)
  // Z
  // Z Y
  // Z Y X
  // Formula: alpha[25 - j]
  // ============================================================
  print('\n--- 7. Reverse Alphabet Triangle ---');
  for (int i = 1; i <= n; i++) {
    String row = '';
    for (int j = 0; j < i; j++) {
      row += '${alpha[25 - j]} ';
    }
    print(row);
  }

  // ============================================================
  // 8. Mirrored Reverse Alphabet Triangle
  // Z Y X W V
  // Z Y X W
  // Z Y X
  // Formula: Z-based decreasing triangle
  // ============================================================
  print('\n--- 8. Mirrored Reverse Alphabet Triangle ---');
  for (int i = n; i >= 1; i--) {
    String row = '';
    for (int j = 0; j < i; j++) {
      row += '${alpha[25 - j]} ';
    }
    print(row);
  }

  // ============================================================
  // 9. Alphabet Diamond
  //     A
  //    ABA
  //   ABCBA
  //    ABA
  //     A
  // Formula: upper = palindrome pyramid, lower = inverted
  // ============================================================
  print('\n--- 9. Alphabet Diamond ---');
  for (int i = 0; i < n; i++) {           // upper half
    String row = '';
    for (int j = i; j < n - 1; j++) {
      row += ' ';
    }
    for (int j = 0; j <= i; j++) {
      row += alpha[j];
    }
    for (int j = i - 1; j >= 0; j--) {
      row += alpha[j];
    }
    print(row);
  }
  for (int i = n - 2; i >= 0; i--) {     // lower half
    String row = '';
    for (int j = i; j < n - 1; j++) {
      row += ' ';
    }
    for (int j = 0; j <= i; j++) {
      row += alpha[j];
    }
    for (int j = i - 1; j >= 0; j--) {
      row += alpha[j];
    }
    print(row);
  }

  // ============================================================
  // 10. Column-wise Shifting Alphabet
  // A B C D E
  // B C D E F
  // C D E F G
  // Formula: alpha[i + j]
  // ============================================================
  print('\n--- 10. Column-wise Shifting Alphabet ---');
  for (int i = 0; i < n; i++) {
    String row = '';
    for (int j = 0; j < n; j++) {
      row += '${alpha[i + j]} ';
    }
    print(row);
  }

  // ============================================================
  // 11. Alphabet Cross (Plus)
  //     A
  //     B
  // A B C D E
  //     D
  //     E
  // Formula: i==mid → full row, j==mid → col letter
  // ============================================================
  print('\n--- 11. Alphabet Cross (Plus) ---');
  int mid = n ~/ 2;
  for (int i = 0; i < n; i++) {
    String row = '';
    for (int j = 0; j < n; j++) {
      if (i == mid) {
        row += '${alpha[j]} ';
      } else if (j == mid) {
        row += '${alpha[i]} ';
      } else {
        row += '  ';
      }
    }
    print(row);
  }

  // ============================================================
  // 12. Hollow Alphabet Square
  // A A A A A
  // B       B
  // C       C
  // E E E E E
  // Formula: alpha[i] only at borders
  // ============================================================
  print('\n--- 12. Hollow Alphabet Square ---');
  for (int i = 0; i < n; i++) {
    String row = '';
    for (int j = 0; j < n; j++) {
      if (i == 0 || i == n - 1 || j == 0 || j == n - 1) {
        row += '${alpha[i]} ';
      } else {
        row += '  ';
      }
    }
    print(row);
  }

  // ============================================================
  // 13. Butterfly Alphabet
  // A         A
  // AB       BA
  // ABCDE EDCBA
  // Formula: left + spaces(2*(n-i)) + right(mirrored)
  // ============================================================
  print('\n--- 13. Butterfly Alphabet ---');
  for (int i = 1; i <= n; i++) {
    String row = '';
    for (int j = 0; j < i; j++) {
      row += alpha[j];
    }
    for (int j = 1; j <= 2 * (n - i); j++) {
      row += ' ';
    }
    for (int j = i - 1; j >= 0; j--) {
      row += alpha[j];
    }
    print(row);
  }

  // ============================================================
  // 14. Alternating Case Triangle
  // a
  // A b
  // a B c
  // Formula: j%2==0 → alphaL[j] (lower), else alpha[j] (upper)
  // ============================================================
  print('\n--- 14. Alternating Case Triangle ---');
  for (int i = 1; i <= n; i++) {
    String row = '';
    for (int j = 0; j < i; j++) {
      if (j % 2 == 0) {
        row += '${alphaL[j]} ';
      } else {
        row += '${alpha[j]} ';
      }
    }
    print(row);
  }

  // ============================================================
  // 15. Concentric Alphabet Square
  // E E E E E
  // E D D D E
  // E D C D E
  // Formula: alpha[n - min(top,bot,left,right)]
  // ============================================================
  print('\n--- 15. Concentric Alphabet Square ---');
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
      row += '${alpha[n - minVal]} ';
    }
    print(row);
  }
}

/*
=======================================================
  CHEAT SHEET
=======================================================
  alpha  = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ'
  alphaL = 'abcdefghijklmnopqrstuvwxyz'

  Sequential chars      : alpha[j]
  Reverse chars         : alpha[25 - j]
  Row char              : alpha[i]
  Palindrome pyramid    : left(j:0→i) + right(j:i-1→0)
  Diamond               : upper pyramid + lower inverted
  Butterfly             : left + spaces(2*(n-i)) + right
  Alternating case      : j%2==0→alphaL[j], j%2==1→alpha[j]
  Concentric square     : alpha[n - min(top,bot,left,right)]

  Dart interview style:
    String row = '';
    row += '...';    // build in inner loop
    print(row);      // print once per outer loop
=======================================================
*/
