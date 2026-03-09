// prime_number_operations.dart

void main() {
  int n = 29;
  int range = 50;

  print("Is $n prime? ${isPrime(n)}");
  print("Prime numbers up to $range: ${primesInRange(range)}");
  print("Prime count up to $range: ${countPrimes(range)}");
  print("Next prime after $n: ${nextPrime(n)}");
}

/// 1️⃣ Check if a number is prime
bool isPrime(int n) {
  if (n <= 1) return false;
  if (n <= 3) return true;

  for (int i = 2; i * i <= n; i++) {
    if (n % i == 0) return false;
  }
  return true;
}

/// 2️⃣ Get all prime numbers up to a range
List<int> primesInRange(int n) {
  List<int> primes = [];

  for (int i = 2; i <= n; i++) {
    if (isPrime(i)) {
      primes.add(i);
    }
  }
  return primes;
}

/// 3️⃣ Count prime numbers up to a range
int countPrimes(int n) {
  int count = 0;

  for (int i = 2; i <= n; i++) {
    if (isPrime(i)) count++;
  }
  return count;
}

/// 4️⃣ Find next prime number after given number
int nextPrime(int n) {
  int num = n + 1;

  while (!isPrime(num)) {
    num++;
  }
  return num;
}