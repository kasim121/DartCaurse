/*
==========================================================
HOW TO RUN
  swift 02_closures.swift
==========================================================
Closure is a function as a value.
Trailing closure is the last argument.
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
