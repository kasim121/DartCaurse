// File: number_digit_operations_interview.dart

// PATTERN:
// ⭐ Math / Digit Extraction (Core Template)
//
// Used in:
// - Reverse number
// - Sum of digits
// - Palindrome number
// - Armstrong number
// - Digit count
//
// KEY IDEA:
// % 10  → extract digit
// / 10  → remove digit

void main() {
  int n = 12345;

  print("Input number: $n");

  print("First digit              → ${getFirstDigit(n)}");
  print("Last digit              → ${getLastDigit(n)}");
  print("Remove last digit       → ${removeLastDigit(n)}");
  print("Digit count            → ${countDigits(n)}");
  print("Sum of digits          → ${sumOfDigits(n)}");
  print("Reversed number        → ${reverseDigits(n)}");
}

// ============================================================
// 🎯 INTERVIEW FLOW
// ============================================================

// "We extract digits using modulo and remove them using division"


// ============================================================
// 1️⃣ GET First DIGIT
// Time: O(log₁₀ n)
// ============================================================
int getFirstDigit(int n){
  while(n >= 10){
    n ~/= 10;
  }
  return n;
}

// ============================================================
// 1️⃣ GET LAST DIGIT
// Time: O(1)
// ============================================================

int getLastDigit(int n) {
  return n % 10;
}


// ============================================================
// 2️⃣ REMOVE LAST DIGIT
// Time: O(1)
// ============================================================

int removeLastDigit(int n) {
  return n ~/ 10;
}


// ============================================================
// 3️⃣ COUNT DIGITS
// Time: O(d) = O(log n)
// ============================================================

int countDigits(int n) {
  if (n == 0) return 1;

  int count = 0;

  while (n > 0) {
    count++;
    n ~/= 10;
  }

  return count;
}


// ============================================================
// 4️⃣ SUM OF DIGITS
// Time: O(d) = O(log n)
// ============================================================

int sumOfDigits(int n) {
  int sum = 0;

  while (n > 0) {
    sum += n % 10;
    n ~/= 10;
  }

  return sum;
}


// ============================================================
// 5️⃣ REVERSE DIGITS
// Time: O(d) = O(log n)
// ============================================================

int reverseDigits(int n) {
  int reversed = 0;

  while (n > 0) {
    reversed = reversed * 10 + (n % 10);
    n ~/= 10;
  }

  return reversed;
}
