/*
HOW TO RUN: swift stack_balance_valid_brackets.swift
*/
func isBalanced(_ s: String) -> Bool {
    var stack: [Character] = []
    let pair: [Character: Character] = [")": "(", "]": "[", "}": "{"]
    for c in s {
        if "([{".contains(c) { stack.append(c) }
        else {
            if stack.isEmpty || stack.removeLast() != pair[c] { return false }
        }
    }
    return stack.isEmpty
}
print(isBalanced("()[]{}"))
print(isBalanced("(]"))
