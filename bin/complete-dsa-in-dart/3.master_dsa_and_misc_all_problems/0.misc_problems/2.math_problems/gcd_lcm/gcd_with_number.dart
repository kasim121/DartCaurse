void main() {
  int a = 12;
  int b = 18;

  print("Brute GCD: ${gcdBrute(a, b)}");
  print("Optimized GCD: ${gcdOptimized(a, b)}");
}

// ================= BRUTE FORCE =================
int gcdBrute(int a, int b) {
  int minVal = a < b ? a : b; //minValue = 12<18 true=> minValue = 12
  int gcd = 1;

  for (int i = 1; i <= minVal; i++) {
    //1<=6 true
    //(i=1, //6%1 == 0 true && 18 % 1 == 0 true)
    //(i=2, 6%2 == 0 true && 18 % 2 == 0 true
    //(i=3, 6%3 == 0 true && 18 % 3 == 0 true
    //(i=3, 6%3 == 0 true && 18 % 3 == 0 true
    //(i=4, 6%4 == 0 true && 18 % 4 == 2 false
    //(i=5, 6%5 == 1 false && 18 % 5 == 3 false
    //(i=5, 6%6 == 0 true && 18 % 6 == 0 true
    
    if (a % i == 0 && b % i == 0) {
      gcd = i; //gcd = 1, gcd = 2, gcd =3, gcd = 4, gcd = 5
    }
  }

  return gcd;
}

// ================= OPTIMIZED (EUCLID) =================
int gcdOptimized(int a, int b) {
  while (b != 0) {
    int temp = b;
    b = a % b;
    a = temp;
  }
  return a;
}
