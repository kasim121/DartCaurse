void main() {
  String str1 = "ABABAB";
  String str2 = "ABAB";

  print("Brute GCD String: ${gcdOfStringsBrute(str1, str2)}");
  print("Optimized GCD String: ${gcdOfStrings(str1, str2)}");
}

// ================= BRUTE FORCE =================
String gcdOfStringsBrute(String str1, String str2) {
  String smaller = str1.length < str2.length ? str1 : str2;

  for (int i = smaller.length; i > 0; i--) {
    String candidate = smaller.substring(0, i);

    if (isValid(str1, candidate) && isValid(str2, candidate)) {
      return candidate;
    }
  }

  return "";
}

bool isValid(String str, String pattern) {
  if (str.length % pattern.length != 0) return false;

  int times = str.length ~/ pattern.length;
  String result = "";

  for (int i = 0; i < times; i++) {
    result += pattern;
  }

  return result == str;
}

// ================= OPTIMIZED =================
String gcdOfStrings(String str1, String str2) {
  if (str1 + str2 != str2 + str1) return "";

  int gcdLength = gcd(str1.length, str2.length);

  return str1.substring(0, gcdLength);
}

// Reuse number GCD
int gcd(int a, int b) {
  while (b != 0) {
    int temp = b;
    b = a % b;
    a = temp;
  }
  return a;
}