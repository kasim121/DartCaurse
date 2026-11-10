// ===============================================================
// 🔹 Reverse String (Two Pointer) — Easy
// ===============================================================
//
// Input  : "reverse"
// Output : "esrever"
//
// Input  : "hello"
// Output : "olleh"
// ===============================================================

void main() {
  String str = "reverse";

  var result = reverseString(str);

  print("Input  : $str");
  print("Output : $result");
}

String reverseString(String str) {
  List<String> chars = str.split('');

  int left = 0;
  int right = chars.length - 1;

  while (left < right) {
    String temp = chars[left];
    chars[left] = chars[right];
    chars[right] = temp;

    left++;
    right--;
  }

  return chars.join();
}
