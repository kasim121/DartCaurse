// ===============================================================
// 🔹 Longest Palindromic Substring (Expand Center) — Medium
// ===============================================================
//
// Start at a center, expand left-- and right++ while chars match.
// Check odd centers (i, i) and even centers (i, i+1).
//
// Input  : "babad"
// Output : "bab"   (or "aba")
//
// Input  : "cbbd"
// Output : "bb"
// ===============================================================

void main() {
  String str = "babad";

  var result = longestPalindrome(str);

  print("Input  : $str");
  print("Output : $result");
}

String longestPalindrome(String str) {
  if (str.isEmpty) {
    return "";
  }

  int start = 0;
  int maxLen = 1;

  for (int i = 0; i < str.length; i++) {
    List<int> odd = expand(str, i, i);
    List<int> even = expand(str, i, i + 1);
    List<int> best = (odd[1] - odd[0] >= even[1] - even[0]) ? odd : even;

    int len = best[1] - best[0] + 1;
    if (len > maxLen) {
      start = best[0];
      maxLen = len;
    }
  }

  return str.substring(start, start + maxLen);
}

List<int> expand(String str, int left, int right) {
  while (left >= 0 && right < str.length && str[left] == str[right]) {
    left--;
    right++;
  }
  return [left + 1, right - 1];
}
