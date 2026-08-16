// ===============================================================
// 🔹 Reverse Each Word (Two Pointer) — Easy
// ===============================================================
//
// Input  : "Reverse words in dart"
// Output : "esreveR sdrow ni trad"
//
// Input  : "Let's take LeetCode contest"
// Output : "s'teL ekat edoCteeL tsetnoc"
// ===============================================================

void main() {
  String str = "Reverse words in dart";

  var result = reverseEachWord(str);

  print("Input  : $str");
  print("Output : $result");
}

String reverseEachWord(String str) {
  List<String> words = str.split(' ');

  for (int i = 0; i < words.length; i++) {
    List<String> chars = words[i].split('');

    int left = 0;
    int right = chars.length - 1;

    while (left < right) {
      String temp = chars[left];
      chars[left] = chars[right];
      chars[right] = temp;

      left++;
      right--;
    }

    words[i] = chars.join();
  }

  return words.join(' ');
}
