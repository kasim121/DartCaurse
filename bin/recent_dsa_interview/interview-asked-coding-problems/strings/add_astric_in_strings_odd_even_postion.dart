void main() {
  String str = "abcde";
  var res = addAstricAtevenPoistionFun(str);
  print(res);
}

String addAstricAtevenPoistionFun(String str) {
  String res = "";
  for (int i = 0; i < str.length; i++) {
    if (i % 2 == 0 && i != str.length) {
      res += "*";
    }
    res+=str[i];
  }
  return res;
}
