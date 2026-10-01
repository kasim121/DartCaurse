// File: prime_number_interview.dart

// ======================================================
//                  PRIME NUMBER
// ======================================================
//
// Problems:
// 1. Check if a number is Prime
// 2. Print all Primes up to N
// 3. Find Next Prime
//
// ======================================================
// REQUIRED APPROACHES
// ======================================================
//
// Check Prime
// 1. Brute  : O(n)
// 2. Better : O(√n) ⭐
//
// Print Primes
// 1. Brute  : O(n√n)
// 2. Optimal: Sieve of Eratosthenes O(n log log n) ⭐
//
// ======================================================

void main() {
  int n = 29; 
  int range = 50;

  print("Is 4 Prime? (Brute)  : ${isPrimeBrute(4)}");
  print("Is $n Prime? (Better) : ${isPrimeBetter(n)}");

  print("\nPrimes up to $range (Brute)");
  print(primesBrute(range));

  print("\nPrimes up to $range (Optimal)");
  print(primesSieve(range));

  print("\nNext Prime after $n : ${nextPrime(n)}");
}

// ======================================================
// WHY BRUTE FORCE FAILS ?
// ======================================================
//
// Check Prime Example:
//
// n = 97
//
// Brute Force:
//
// 97 % 2
// 97 % 3
// 97 % 4
// ...
// 97 % 95
// 97 % 96
//
// Total = 95 checks.
//
// ------------------------------------------------------
//
// Observation:
//
// Factors always appear in pairs.
//
// Example:
//
// 36
//
// 1 × 36
// 2 × 18
// 3 × 12
// 4 × 9
// 6 × 6
//
// √36 = 6
//
// Notice that after √36, the factor pairs are:
//
// 9 × 4
// 12 × 3
// 18 × 2
// 36 × 1
//
// These are NOT new factor pairs.
// They are simply the same pairs in reverse order.
//
// Therefore, if a number has a factor greater than √n,
// its matching factor must already be less than or equal
// to √n, and we would have already found it.
//
// So checking after √n is unnecessary because
// no new factors can exist beyond that point.
//
// Example:
//
// n = 29
//
// √29 ≈ 5
//
// We only check:
//
// 29 % 2
// 29 % 3
// 29 % 4
// 29 % 5
//
// We DO NOT need to check:
//
// 29 % 6
// 29 % 7
// ...
// 29 % 28
//
// If 29 had a factor greater than 5,
// the other factor would have been less than 5,
// and we would already have found it.
//
// ------------------------------------------------------
//
// Large Example:
//
// n = 1,000,000
//
// Brute:
//
// Check:
//
// 2 → 999999
//
// ≈ 1,000,000 checks
//
// Better:
//
// √1,000,000 = 1000
//
// Check:
//
// 2 → 1000
//
// Only 999 checks.
//
// Time:
//
// Brute  : O(n)
// Better : O(√n)
//
// ======================================================
// WHY SIEVE IS OPTIMAL ?
// ======================================================
//
// Goal:
//
// Print all primes from 1 to N.
//
// Brute:
//
// Check every number separately.
//
// Example:
//
// 2 ✓
// 3 ✓
// 4 ✗
// 5 ✓
// 6 ✗
// 7 ✓
// ...
//
// Many repeated divisibility checks.
//
// ------------------------------------------------------
//
// Sieve:
//
// Initially:
//
// 0 1 2 3 4 5 6 7 8 9 10
//
// F F T T T T T T T T T
//
// Step 1:
//
// Prime = 2
//
// Mark:
//
// 4 6 8 10
//
// F F T T F T F T F T F
//
// Step 2:
//
// Prime = 3
//
// Mark:
//
// 9
//
// F F T T F T F T F F F
//
// Step 3:
//
// Skip 4 (already marked)
//
// Final:
//
// 2 3 5 7
//
// Every composite number is marked exactly once.
//
// Time:
//
// O(n log log n)
//
// ======================================================
// 1. BRUTE FORCE
// Check till n-1
// Time : O(n)
// ======================================================

bool isPrimeBrute(int n) {
  if (n <= 1) return false;

  for (int i = 2; i < n; i++) {
    if (n % i == 0) return false;
  }

  return true;
}

// ======================================================
// 2. BETTER
// Check till √n
// Time : O(√n)
// ======================================================

bool isPrimeBetter(int n) {
  if (n <= 1) return false;

  for (int i = 2; i * i <= n; i++) {
    if (n % i == 0) return false;
  }

  return true;
}

// ======================================================
// PRINT PRIMES (BRUTE)
//
// Time : O(n√n)
// ======================================================

List<int> primesBrute(int n) {
  List<int> primes = [];

  for (int i = 2; i <= n; i++) {
    if (isPrimeBetter(i)) {
      primes.add(i);
    }
  }

  return primes;
}

// ======================================================
// PRINT PRIMES (OPTIMAL)
//
// Sieve of Eratosthenes
// 
// Time : O(n log log n)
// Space: O(n)
// ======================================================

List<int> primesSieve(int n) {
  List<bool> isPrime = List.filled(n + 1, true);

  isPrime[0] = false;
  isPrime[1] = false;

  for (int i = 2; i * i <= n; i++) {
    if (isPrime[i]) {
      for (int j = i * i; j <= n; j += i) {
        isPrime[j] = false;
      }
    }
  }

  List<int> primes = [];

  for (int i = 2; i <= n; i++) {
    if (isPrime[i]) {
      primes.add(i);
    }
  }

  return primes;
}

// ======================================================
// NEXT PRIME
// ======================================================

int nextPrime(int n) {
  int num = n + 1;

  while (!isPrimeBetter(num)) {
    num++;
  }

  return num;
}