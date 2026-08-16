// ===============================================================
// 🔹 Backspace String Compare (Two Pointer) — Medium
// ===============================================================
//
// Compare two strings after applying backspaces ('#').
// Walk both strings from the end and skip deleted chars.
//
// Input  : s = "ab#c" , t = "ad#c"
// Output : true    (both become "ac")
//
// Input  : s = "ab##" , t = "c#d#"
// Output : true    (both become "")
// ===============================================================

void main() {
  String s = "ab#c";
  String t = "ad#c";

  var result = backspaceCompare(s, t);

  print("Input  : s = $s , t = $t");
  print("Output : $result");
}

bool backspaceCompare(String s, String t) {
  int i = s.length - 1;
  int j = t.length - 1;

  while (i >= 0 || j >= 0) {
    i = nextValidIndex(s, i);
    j = nextValidIndex(t, j);

    if (i < 0 && j < 0) {
      return true;
    }
    if (i < 0 || j < 0) {
      return false;
    }
    if (s[i] != t[j]) {
      return false;
    }

    i--;
    j--;
  }

  return true;
}

int nextValidIndex(String str, int index) {
  int skip = 0;

  while (index >= 0) {
    if (str[index] == '#') {
      skip++;
      index--;
    } else if (skip > 0) {
      skip--;
      index--;
    } else {
      break;
    }
  }

  return index;
}
