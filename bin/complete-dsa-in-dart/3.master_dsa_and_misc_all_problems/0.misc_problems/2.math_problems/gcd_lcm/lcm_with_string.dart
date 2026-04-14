void main() {
  String str1 = "AB";
  String str2 = "ABAB";

  print("LCM String: ${lcmOfStrings(str1, str2)}");
}

String lcmOfStrings(String str1, String str2) {
  // Check if valid pattern exists
  if (str1 + str2 != str2 + str1) return "";

  int lcmLength = lcm(str1.length, str2.length);

  String base = str1.substring(0, gcd(str1.length, str2.length));

  int times = lcmLength ~/ base.length;

  String result = "";
  for (int i = 0; i < times; i++) {
    result += base;
  }

  return result;
}

// GCD
int gcd(int a, int b) {
  while (b != 0) {
    int temp = b;
    b = a % b;
    a = temp;
  }
  return a;
}

// LCM
int lcm(int a, int b) {
  return (a * b) ~/ gcd(a, b);
}

/*
LCM String: ABAB

Exited.
*/