import 'dart:math';

void main() {
  // ==============================
  // NUMBER SWAPPING
  // ==============================
  int a = 10, b = 20;
  int num = 12345;

  print("Swap numbers (temp): ${swapUsingTemp(a, b)}");
  print("Swap numbers (XOR): ${swapUsingXor(a, b)}");
  print("Swap digits (math): ${swapDigits(num)}");

  // ==============================
  // STRING / ARRAY SWAPPING
  // ==============================
  String str = "hello";
  List<int> arr = [1, 2, 3, 4, 5];

  print("Reverse string: ${reverseString(str)}");
  print("Swap first & last char: ${swapFirstLast(str)}");
  print("Reverse array: ${reverseArray(arr)}");
}

// ============================================================
// 🎯 PATTERN:
// Numbers → Math / direct swap
// Strings/Arrays → Two-pointer
// ============================================================


// ============================================================
// ✅ 1. Swap using TEMP (RECOMMENDED)
// ============================================================

List<int> swapUsingTemp(int a, int b) {
  int temp = a;
  a = b;
  b = temp;
  return [a, b];
}


// ============================================================
// ✅ 2. Swap using XOR (DSA / Bit Manipulation)
// ============================================================

List<int> swapUsingXor(int a, int b) {
  /*
  XOR properties:
  a ^ b ^ b = a
  */

  if (a != b) { // safety check (important)
    a = a ^ b;
    b = a ^ b;
    a = a ^ b;
  }

  return [a, b];
}


// ============================================================
// ✅ 3. Swap first & last digit (MATH)
// ============================================================

int swapDigits(int n) {
  /*
  Example: 12345 → 52341
  */

  int digits = n.toString().length;

  int last = n % 10;

  int first = n;
  while (first >= 10) {
    first ~/= 10;
  }

  int middle = (n % pow(10, digits - 1).toInt()) ~/ 10;

  return last * pow(10, digits - 1).toInt()
      + middle * 10
      + first;
}


// ============================================================
// ✅ 4. Reverse string (TWO POINTER)
// ============================================================

String reverseString(String s) {
  List<String> arr = s.split('');

  int left = 0;
  int right = arr.length - 1;

  while (left < right) {
    String temp = arr[left];
    arr[left] = arr[right];
    arr[right] = temp;

    left++;
    right--;
  }

  return arr.join();
}


// ============================================================
// ✅ 5. Swap first & last character
// ============================================================

String swapFirstLast(String s) {
  List<String> arr = s.split('');

  String temp = arr[0];
  arr[0] = arr[arr.length - 1];
  arr[arr.length - 1] = temp;

  return arr.join();
}


// ============================================================
// ✅ 6. Reverse array (TWO POINTER)
// ============================================================

List<int> reverseArray(List<int> arr) {
  int left = 0;
  int right = arr.length - 1;

  while (left < right) {
    int temp = arr[left];
    arr[left] = arr[right];
    arr[right] = temp;

    left++;
    right--;
  }

  return arr;
}
