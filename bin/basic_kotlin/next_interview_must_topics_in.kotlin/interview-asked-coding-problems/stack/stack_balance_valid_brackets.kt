/*
HOW TO RUN: kotlinc -script stack_balance_valid_brackets.kt
*/
fun isBalanced(s: String): Boolean {
    val stack = ArrayDeque<Char>()
    val pair = mapOf(')' to '(', ']' to '[', '}' to '{')
    for (c in s) {
        if (c in "([{") stack.addLast(c)
        else {
            if (stack.isEmpty() || stack.removeLast() != pair[c]) return false
        }
    }
    return stack.isEmpty()
}
println(isBalanced("()[]{}"))
println(isBalanced("(]"))
