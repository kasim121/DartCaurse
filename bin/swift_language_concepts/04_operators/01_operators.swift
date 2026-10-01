/*
==========================================================
HOW TO RUN
  swift 01_operators.swift
==========================================================
SPEAKING ANSWER

WHAT ARE OPERATORS
Operators are symbols that perform an operation on values.

Arithmetic : + - * / %
Comparison : == != < >
Logical    : && || !
Range      : 1...5

Interview:
"... is a closed range. contains checks if a value is in it."
==========================================================
*/

func main() {
    print(10 + 3)
    print(10 % 3)
    print(10 > 3)
    print(true && false)
    print((1...5).contains(3))
}

main()
