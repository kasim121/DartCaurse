// ===============================================================
// 🔹 Minimum Window Substring (Variable Window) — Hard
// ===============================================================
//
// Smallest window in s that covers every character of t.
//
// Input  : s = "ADOBECODEBANC" , t = "ABC"
// Output : "BANC"
//
// Input  : s = "a" , t = "a"
// Output : "a"
// ===============================================================

void main() {
  String s = "ADOBECODEBANC";
  String t = "ABC";

  var result = minWindow(s, t);

  print("Input  : s = $s , t = $t");
  print("Output : $result");
}

String minWindow(String s, String t) {
  if (t.length > s.length) {
    return "";
  }

  Map<String, int> need = {};
  for (int i = 0; i < t.length; i++) {
    need[t[i]] = (need[t[i]] ?? 0) + 1;
  }

  int required = need.length;
  int formed = 0;
  Map<String, int> window = {};

  int left = 0;
  int minLen = s.length + 1;
  int start = 0;

  for (int right = 0; right < s.length; right++) {
    String c = s[right];
    window[c] = (window[c] ?? 0) + 1;

    if (need.containsKey(c) && window[c] == need[c]) {
      formed++;
    }

    while (formed == required) {
      int len = right - left + 1;
      if (len < minLen) {
        minLen = len;
        start = left;
      }

      String d = s[left];
      window[d] = window[d]! - 1;

      if (need.containsKey(d) && window[d]! < need[d]!) {
        formed--;
      }

      left++;
    }
  }

  return minLen == s.length + 1 ? "" : s.substring(start, start + minLen);
}
