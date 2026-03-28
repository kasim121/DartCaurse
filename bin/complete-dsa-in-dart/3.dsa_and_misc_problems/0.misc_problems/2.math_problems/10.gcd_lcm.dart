/*
🧾 Problem:
Find GCD and LCM of two numbers.

📥 Input:
a = 12
b = 18

📤 Output:
GCD: 6
LCM: 36
*/

// 🔹 Function to find GCD (Euclidean Algorithm)
int findGCD(int a, int b) {
  while (b != 0) {
    int temp = b;
    b = a % b;
    a = temp;
  }
  return a;
}

// 🔹 Function to find LCM
int findLCM(int a, int b) {
  return (a * b) ~/ findGCD(a, b);
}

void main() {
  int a = 12; // ✅ Static input
  int b = 18;

  int gcd = findGCD(a, b);
  int lcm = findLCM(a, b);

  print("Input: a = $a, b = $b");
  print("GCD: $gcd");
  print("LCM: $lcm");
}