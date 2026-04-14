/*
Check for Prime Number

Last Updated : 1 Apr, 2026
Given a number n, check whether it is a prime number or not.
Note: A prime number is a number greater than 1 that has no positive divisors other than 1 and itself.

Input: n = 7
Output: true
Explanation: 7 is a prime number because it is greater than 1 and has no divisors other than 1 and itself.

Input: n = 25
Output: false
Explanation: 25 is not a prime number because it is divisible by 5 (25 = 5 × 5), so it has divisors other than 1 and itself.

Input: n = 1
Output: false
Explanation: 1 has only one divisor (1 itself), which is not sufficient for it to be considered prime.
*/

void main() {
  List<int> tests = [7, 25, 1, 2, 3, 4, 5, 6, 9, 11];

  for (int n in tests) {
    print("Number: $n → Is Prime? ${isPrime(n)}");
  }
}

bool isPrime(int n) {
  if (n <= 1) {
    return false;
  }
  for (int i = 2; i * i <= n; i++) {
    if (n % i == 0) {
      return false;
    }
  }
  return true;
}
/*
Number: 7 → Is Prime? true
Number: 25 → Is Prime? false
Number: 1 → Is Prime? false
Number: 2 → Is Prime? true
Number: 3 → Is Prime? true
Number: 4 → Is Prime? false
Number: 5 → Is Prime? true
Number: 6 → Is Prime? false
Number: 9 → Is Prime? false
Number: 11 → Is Prime? true
*/