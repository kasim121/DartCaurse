// ===============================================================
// 🔹 Valid Palindrome II (Two Pointer) — Medium
// ===============================================================
//
// Can skip at most one character.
// On mismatch, try skip left OR skip right.
//
// Input  : "abca"
// Output : true    (skip 'b' or skip 'c')
//
// Input  : "abc"
// Output : false
// ===============================================================

void main() {
  String str = "abca";

  var result = validPalindrome(str);

  print("Input  : $str");
  print("Output : $result");
}

bool validPalindrome(String str) {
  int left = 0;
  int right = str.length - 1;

  while (left < right) {
    if (str[left] != str[right]) {
      return isPalindromeRange(str, left + 1, right) ||
          isPalindromeRange(str, left, right - 1);
    }

    left++;
    right--;
  }

  return true;
}

bool isPalindromeRange(String str, int left, int right) {
  while (left < right) {
    if (str[left] != str[right]) {
      return false;
    }
    left++;
    right--;
  }
  return true;
}
