// CONCEPT:
// LCM = (a*b)/GCD

// INPUT:
//a=12,b=18

// OUTPUT:
// 36

void main() {
  int a = 12, b = 18;
  int x = a, y = b;

  while (y != 0) {
    int temp = y;
    y = x % y;
    x = temp;
  }

  int gcd = x;
  int lcm = (a * b) ~/ gcd;

  print(lcm);
}