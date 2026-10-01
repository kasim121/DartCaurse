/*
==========================================================
HOW TO RUN
  swift 03_any_tuple.swift
==========================================================
SPEAKING ANSWER

WHAT IS ANY
Any means the variable can hold any type.
The real type is checked at runtime.

WHAT IS A TUPLE
A tuple is a small group of values,
like (name: "Kasim", age: 30).

WHAT IS VOID
Void means the function does not return a useful value.
==========================================================
*/

func greet() {
    print("hi")
}

func main() {
    var value: Any = 10
    print(value)
    value = "Kasim"
    print(value)

    let pair = (name: "Kasim", age: 30)
    print(pair.name)
    greet()
}

main()
