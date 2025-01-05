bool isValid(String s) {
  Map<String, String> map = {')': '(', '}': '{', ']': '['};
  List<String> stack = [];
  for (var char in s.split('')) {
    if (map.containsKey(char)) {
      String topElement = stack.isNotEmpty ? stack.removeLast() : '#';
      if (map[char] != topElement) {
        return false;
      }
    } else {
      stack.add(char);
    }
    return stack.isEmpty;
  }
  return false;
}
// bool isValid(String s) {
//   List<String> stack = [];
//   Map<String, String> mapping = {')': '(', '}': '{', ']': '['};

//   for (var char in s.split('')) {
//     if (mapping.containsKey(char)) {
//       // Check the top of the stack
//       String topElement = stack.isNotEmpty ? stack.removeLast() : '#';

//       if (mapping[char] != topElement) {
//         return false;
//       }
//     } else {
//       // Push opening brackets onto the stack
//       stack.add(char);
//     }
//   }

//   // If the stack is empty, the string is valid
//   return stack.isEmpty;
// }

void main() {
  //for one  input
  // Single test case
  String input = "{[]()}";
  print('Input: $input -> Output: ${isValid(input)}');
  print('=============================================');
  // For multple input Test cases
  List<String> testCases = ["()", "()[]{}", "(]", "([)]", "{[]()}"];

  for (String testCase in testCases) {
    print('Input: $testCase -> Output: ${isValid(testCase)}');
  }
}
/*
 Iteration    Character    Action                         Stack State
  1            {            Add { to stack                 [{]
  2            [            Add [ to stack                 [{, []
  3            ]            Match ] with [ and remove from stack   [{]
  4            (            Add ( to stack                 [{, (]
  5            )            Match ) with ( and remove from stack   [{]
  6            }            Match } with { and remove from stack   []
  */