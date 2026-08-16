// ===============================================================
// 🔹 String Compression (Same Direction Two Pointer)
// ===============================================================
//
// Input  : "aaabbc"
// Output : "a3b2c1"
//
// Input  : "aabbccc"
// Output : "a2b2c3"
// ===============================================================

void main() {
  String str = "aaabbc";

  var result = compressString(str);

  print("Input  : $str");
  print("Output : $result");
}

String compressString(String str) {
  if (str.isEmpty) {
    return str;
  }

  List<String> chars = str.split('');
  List<String> result = [];

  int read = 0;

  while (read < chars.length) {
    String current = chars[read];
    int count = 0;

    while (read < chars.length && chars[read] == current) {
      count++;
      read++;
    }

    result.add(current);
    result.add(count.toString());
  }

  return result.join();
}
