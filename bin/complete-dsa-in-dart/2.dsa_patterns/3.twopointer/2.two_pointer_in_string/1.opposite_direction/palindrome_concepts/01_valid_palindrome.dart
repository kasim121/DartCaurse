// ===============================================================
// 🔹 Valid Palindrome (Two Pointer) — Easy
// ===============================================================
//
// Same movement as reverse, but compare instead of swap.
//
// Input  : "madam"
// Output : true
//
// Input  : "hello"
// Output : false
// ===============================================================

void main() {
  String str = "madam";

  var result = isPalindrome(str);

  print("Input  : $str");
  print("Output : $result");
}

bool isPalindrome(String str) {
  int left = 0;
  int right = str.length - 1;

  while (left < right) {
    if (str[left] != str[right]) {
      return false;
    }

    left++;
    right--;
  }

  return true;
}
