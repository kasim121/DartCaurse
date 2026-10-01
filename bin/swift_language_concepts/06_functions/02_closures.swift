/*
==========================================================
HOW TO RUN
  swift 02_closures.swift
==========================================================
SPEAKING ANSWER

WHAT IS A CLOSURE
A closure is a function as a value.
We can store it in a variable and pass it to another function.

A trailing closure is written after the call
when the last argument is a closure.

Interview:
"map { $0 * 2 } is a trailing closure.
$0 is the first argument."
==========================================================
*/

func operate(_ a: Int, _ b: Int, _ op: (Int, Int) -> Int) -> Int {
    op(a, b)
}

func main() {
    let add = { (x: Int, y: Int) -> Int in x + y }
    print(add(2, 3))
    print(operate(2, 3) { $0 * $1 })
    print([1, 2, 3].map { $0 * 2 })
}

main()
