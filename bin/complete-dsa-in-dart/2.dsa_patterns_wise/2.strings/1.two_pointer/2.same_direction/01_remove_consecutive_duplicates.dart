// ===============================================================
// 🔹 Remove Consecutive Duplicates (Same Direction Two Pointer)
// ===============================================================
//
// Input  : "aabbcca"
// Output : "abca"
//
// Input  : "aaabbc"
// Output : "abc"
// ===============================================================

void main() {
  String str = "aabbcca";

  var result = removeConsecutiveDuplicates(str);

  print("Input  : $str");
  print("Output : $result");
}

String removeConsecutiveDuplicates(String str) {
  if (str.isEmpty) {
    return str;
  }

  List<String> chars = str.split('');

  int write = 1;

  for (int read = 1; read < chars.length; read++) {
    if (chars[read] != chars[write - 1]) {
      chars[write] = chars[read];
      write++;
    }
  }

  return chars.sublist(0, write).join();
}
