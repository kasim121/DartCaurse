/*
==========================================================
HOW TO RUN
  swift 01_functions.swift
==========================================================
SPEAKING ANSWER

WHAT IS A FUNCTION
A function is a named block of code that we can call.

Swift functions can have named parameters,
default values, and a return type with ->.
_ hides the first parameter name at the call site.

Interview:
"func add(_ a: Int, b: Int = 1) -> Int means
I can call add(2, b: 3) or add(5)."
==========================================================
*/

func add(_ a: Int, b: Int = 1) -> Int { a + b }

func main() {
    print(add(2, b: 3))
    print(add(5))
}

main()
