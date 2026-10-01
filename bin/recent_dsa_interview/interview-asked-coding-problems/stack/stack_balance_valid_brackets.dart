void main() {
  String str = "({[]})";
  var res = balanceBracketFun(str);
  print(res);
}

bool balanceBracketFun(String str) {
  List<String> stack = [];
  for (int i = 0; i < str.length; i++) {
    String current = str[i];
    if (current == "(" || current == "{" || current == "[") {
      stack.add(current);
    } else {
      if (stack.isEmpty) {
        return false;
      }
      String last = stack.removeLast();

      if (last == "(" && current != ")") {
        return false;
      }
      if (last == "{" && current != "}") {
        return false;
      }
      if (last == "[" && current != "]") {
        return false;
      }
    }
  }
  return stack.isEmpty;
}
