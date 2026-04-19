// File: prime_number_interview.dart

// PATTERN:
// 1. Brute Force → Check till n
// 2. Better → Check till √n
// 3. Optimal → Sieve of Eratosthenes ⭐

// PROBLEM:
// Prime operations:
// - Check prime
// - List primes
// - Count primes
// - Next prime

void main() {
  int n = 29;
  int range = 50;

  print("Is $n prime? (Brute)   → ${isPrimeBrute(n)}");
  print("Is $n prime? (Better)  → ${isPrimeBetter(n)}");

  print("\nPrimes up to $range (Brute)  → ${primesBrute(range)}");
  print("Primes up to $range (Optimal)→ ${primesSieve(range)}");

  print("\nCount primes up to $range (Brute) → ${countPrimesBrute(range)}");
  print("Count primes up to $range (Optimal) → ${countPrimesSieve(range)}");

  print("\nNext prime after $n → ${nextPrime(n)}");
}

// ============================================================
// 1️⃣ BRUTE FORCE (Check till n)
// Time: O(n)
// ============================================================

bool isPrimeBrute(int n) {
  if (n <= 1) return false;

  for (int i = 2; i < n; i++) {
    if (n % i == 0) return false;
  }

  return true;
}

// ============================================================
// 2️⃣ BETTER (Check till √n)
// Time: O(√n)
// ============================================================

bool isPrimeBetter(int n) {
  if (n <= 1) return false;

  for (int i = 2; i * i <= n; i++) {
    if (n % i == 0) return false;
  }

  return true;
}

// ============================================================
// 3️⃣ BRUTE RANGE (Using isPrime)
// Time: O(n√n)
// ============================================================

List<int> primesBrute(int n) {
  List<int> primes = [];

  for (int i = 2; i <= n; i++) {
    if (isPrimeBetter(i)) {
      primes.add(i);
    }
  }

  return primes;
}

// ============================================================
// 4️⃣ OPTIMAL ⭐ SIEVE OF ERATOSTHENES
// Time: O(n log log n)
// ============================================================

void main() {
  primesSieve(10);
}

List<int> primesSieve(int n) {

  // Step 1: Create array of size n+1
  // index:   0     1     2     3     4     5     6     7     8     9     10
  // value: [true, true, true, true, true, true, true, true, true, true, true]
  List<bool> isPrime = List.filled(n + 1, true);

  // Step 2: mark base cases
  isPrime[0] = false;
  isPrime[1] = false;

  // [false,false,true,true,true,true,true,true,true,true,true]

  // ================= OUTER LOOP =================
  // for (init; condition; update)

  for (int i = 2; i * i <= n; i++) {
    // INIT: i = 2 (first time only)
    // CONDITION: i*i <= n

    // -------- Iteration 1 --------
    // i = 2 → 2*2 <= 10 → true → enter loop

    if (isPrime[i]) {
      // isPrime[2] = true → enter inner loop

      // ============ INNER LOOP ============
      for (int j = i * i; j <= n; j += i) {

        // INIT (only once when loop starts):
        // j = i*i = 2*2 = 4

        // --- Iteration 1 ---
        // CONDITION: 4 <= 10 → true
        // ACTION:
        isPrime[j] = false;   // mark 4

        // UPDATE: j = 4 + 2 = 6

        // --- Iteration 2 ---
        // CONDITION: 6 <= 10 → true
        // ACTION:
        isPrime[j] = false;   // mark 6

        // UPDATE: j = 6 + 2 = 8

        // --- Iteration 3 ---
        // CONDITION: 8 <= 10 → true
        // ACTION:
        isPrime[j] = false;   // mark 8

        // UPDATE: j = 8 + 2 = 10

        // --- Iteration 4 ---
        // CONDITION: 10 <= 10 → true
        // ACTION:
        isPrime[j] = false;   // mark 10

        // UPDATE: j = 10 + 2 = 12

        // --- Iteration 5 ---
        // CONDITION: 12 <= 10 → false → INNER LOOP TERMINATES
      }
    }

    // UPDATE OUTER LOOP: i++ → i = 3

    // -------- Iteration 2 --------
    // i = 3 → 3*3 <= 10 → true

    if (isPrime[i]) {
      // isPrime[3] = true

      for (int j = i * i; j <= n; j += i) {

        // INIT: j = 3*3 = 9

        // --- Iteration 1 ---
        // CONDITION: 9 <= 10 → true
        isPrime[j] = false;   // mark 9

        // UPDATE: j = 9 + 3 = 12

        // --- Iteration 2 ---
        // CONDITION: 12 <= 10 → false → INNER LOOP TERMINATES
      }
    }

    // UPDATE OUTER LOOP: i++ → i = 4

    // -------- Iteration 3 --------
    // i = 4 → 4*4 <= 10 → false
    // OUTER LOOP TERMINATES HERE
  }

  // ================= COLLECT PRIMES =================

  List<int> primes = [];

  for (int i = 2; i <= n; i++) {
    // i = 2 → true  → add
    // i = 3 → true  → add
    // i = 4 → false → skip
    // i = 5 → true  → add
    // i = 6 → false → skip
    // i = 7 → true  → add
    // i = 8 → false → skip
    // i = 9 → false → skip
    // i = 10 → false → skip

    if (isPrime[i]) {
      primes.add(i);
    }
  }

  // Final result: [2, 3, 5, 7]
  return primes;
}

// ============================================================
// COUNT PRIMES
// ============================================================

int countPrimesBrute(int n) {
  int count = 0;

  for (int i = 2; i <= n; i++) {
    if (isPrimeBetter(i)) count++;
  }

  return count;
}

int countPrimesSieve(int n) {
  return primesSieve(n).length;
}

// ============================================================
// NEXT PRIME
// ============================================================

int nextPrime(int n) {
  int num = n + 1;

  while (!isPrimeBetter(num)) {
    num++;
  }

  return num;
}
/*
Is 29 prime? (Brute)   → true
Is 29 prime? (Better)  → true

Primes up to 50 (Brute)  → [2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37, 41, 43, 47]
Primes up to 50 (Optimal)→ [2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37, 41, 43, 47]

Count primes up to 50 (Brute) → 15
Count primes up to 50 (Optimal) → 15

Next prime after 29 → 31

*/
