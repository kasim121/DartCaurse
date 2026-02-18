void main(){

  // Bitwise AND (&)
  // Name: Bitwise AND
  // Concept: Result bit is 1 only if both bits are 1
  // Input:
  // x = 6 → 0110
  // y = 3 → 0011
  // Result:
  // 0110
  // 0011
  // ----
  // 0010 → 2
  int x=6;
  int y=3;
  print(x&y); // Output:2

  // Bitwise OR (|)
  // Name: Bitwise OR
  // Concept: Result bit is 1 if any bit is 1
  // Input:
  // p = 4 → 0100
  // q = 1 → 0001
  // Result:0101 → 5
  int p=4;
  int q=1;
  print(p|q); // Output:5

  // Bitwise XOR (^)
  // Name: Bitwise XOR
  // Concept: Result bit is 1 if bits are different
  // Input:
  // m = 5 → 0101
  // n = 3 → 0011
  // Result:0110 → 6
  int m=5;
  int n=3;
  print(m^n); // Output:6

  // Bitwise NOT (~)
  // Name: Bitwise NOT
  // Concept: Flips all bits using two’s complement
  // Input:
  // z = 7 → 00000111
  // ~z → 11111000 → -8
  int z=7;
  print(~z); // Output:-8
}
