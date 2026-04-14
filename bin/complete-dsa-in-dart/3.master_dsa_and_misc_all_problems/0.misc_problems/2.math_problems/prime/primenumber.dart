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
    if (isPrime[i]) primes.add(i);
  }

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
