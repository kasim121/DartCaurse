// ===============================================================
// 🔹 Reverse Words (Two Pointer) — Medium
// ===============================================================
//
// Reverse the word order, not the characters inside each word.
//
// Input  : "Reverse words in dart"
// Output : "dart in words Reverse"
//
// Input  : "the sky is blue"
// Output : "blue is sky the"
// ===============================================================

void main() {
  String str = "the sky is blue";

  var result = reverseWords(str);

  print("Input  : $str");
  print("Output : $result");
}

String reverseWords(String str) {
  List<String> words = str.split(' ');

  int left = 0;
  int right = words.length - 1;

  while (left < right) {
    String temp = words[left];
    words[left] = words[right];
    words[right] = temp;

    left++;
    right--;
  }

  return words.join(' ');
}
