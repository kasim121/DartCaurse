// ===============================================================
// 🔹 Longest Substring Without Repeating (Variable Window) — Medium
// ===============================================================
//
// Input  : "abcabcbb"
// Output : 3   ("abc")
//
// Input  : "bbbbb"
// Output : 1   ("b")
// ===============================================================

void main() {
  String s = "abcabcbb";

  var result = lengthOfLongestSubstring(s);

  print("Input  : $s");
  print("Output : $result");
}

int lengthOfLongestSubstring(String s) {
  Set<String> seen = {};
  int left = 0;
  int maxLen = 0;

  for (int right = 0; right < s.length; right++) {
    while (seen.contains(s[right])) {
      seen.remove(s[left]);
      left++;
    }

    seen.add(s[right]);

    int len = right - left + 1;
    if (len > maxLen) {
      maxLen = len;
    }
  }

  return maxLen;
}
