// ===============================================================
// 🔹 Is Subsequence (Same Direction Two Pointer)
// ===============================================================
//
// Input  : s = "abc" , t = "ahbgdc"
// Output : true
//
// Input  : s = "axc" , t = "ahbgdc"
// Output : false
// ===============================================================

void main() {
  String s = "abc";
  String t = "ahbgdc";

  var result = isSubsequence(s, t);

  print("Input  : s = $s , t = $t");
  print("Output : $result");
}

bool isSubsequence(String s, String t) {
  int i = 0;
  int j = 0;

  while (i < s.length && j < t.length) {
    if (s[i] == t[j]) {
      i++;
    }
    j++;
  }

  return i == s.length;
}
