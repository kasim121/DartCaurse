/*
HOW TO RUN: swift functions.swift
Named function, closure, higher-order.
*/
func add(_ a: Int, _ b: Int) -> Int { a + b }
func operate(_ a: Int, _ b: Int, _ op: (Int, Int) -> Int) -> Int { op(a, b) }

func main() {
    let addArrow = { (a: Int, b: Int) -> Int in a + b }
    print(add(2, 3))
    print(addArrow(2, 3))
    print(operate(2, 3) { $0 * $1 })
}

main()
