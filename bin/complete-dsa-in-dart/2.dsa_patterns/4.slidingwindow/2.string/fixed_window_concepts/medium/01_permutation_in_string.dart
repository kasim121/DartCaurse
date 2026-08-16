// ===============================================================
// 🔹 Permutation in String (Fixed Window) — Medium
// ===============================================================
//
// Is any permutation of s1 a substring of s2?
// Window size = s1.length, compare character counts.
//
// Input  : s1 = "ab" , s2 = "eidbaooo"
// Output : true    ("ba")
//
// Input  : s1 = "ab" , s2 = "eidboaoo"
// Output : false
// ===============================================================

void main() {
  String s1 = "ab";
  String s2 = "eidbaooo";

  var result = checkInclusion(s1, s2);

  print("Input  : s1 = $s1 , s2 = $s2");
  print("Output : $result");
}

bool checkInclusion(String s1, String s2) {
  if (s1.length > s2.length) {
    return false;
  }

  List<int> need = List.filled(26, 0);
  List<int> window = List.filled(26, 0);
  int a = 'a'.codeUnitAt(0);

  for (int i = 0; i < s1.length; i++) {
    need[s1.codeUnitAt(i) - a]++;
    window[s2.codeUnitAt(i) - a]++;
  }

  if (_same(need, window)) {
    return true;
  }

  for (int i = s1.length; i < s2.length; i++) {
    window[s2.codeUnitAt(i) - a]++;
    window[s2.codeUnitAt(i - s1.length) - a]--;

    if (_same(need, window)) {
      return true;
    }
  }

  return false;
}

bool _same(List<int> a, List<int> b) {
  for (int i = 0; i < 26; i++) {
    if (a[i] != b[i]) {
      return false;
    }
  }
  return true;
}
