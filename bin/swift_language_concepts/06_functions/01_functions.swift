/*
==========================================================
HOW TO RUN
  swift 01_functions.swift
==========================================================
Named parameters, default values, return type.
==========================================================
*/

func add(_ a: Int, b: Int = 1) -> Int { a + b }

func main() {
    print(add(2, b: 3))
    print(add(5))
}

main()
