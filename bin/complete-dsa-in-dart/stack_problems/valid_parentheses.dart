bool isValid(String s) {
  List<String> stack = [];
  Map<String, String> mapping = {')': '(', '}': '{', ']': '['};

  for (var char in s.split('')) {
    if (mapping.containsKey(char)) {
      // Check the top of the stack
      String topElement = stack.isNotEmpty ? stack.removeLast() : '#';
      if (mapping[char] != topElement) {
        return false;
      }
    } else {
      // Push opening brackets onto the stack
      stack.add(char);
    }
  }

  // If the stack is empty, the string is valid
  return stack.isEmpty;
}

void main() {
  // Test cases
  List<String> testCases = ["()", "()[]{}", "(]", "([)]", "{[]()}"];

  for (String testCase in testCases) {
    print('Input: $testCase -> Output: ${isValid(testCase)}');
  }
}
