/*
==========================================================
HOW TO RUN
  swift 01_generics.swift
==========================================================
SPEAKING ANSWER

WHAT ARE GENERICS
Generics mean one function or type works for many types.

Box<T> can hold String or Int.
func first<T>(_ items: [T]) -> T works for any array type.

Interview:
"Generics avoid rewriting the same code for each type,
and they keep type safety."
==========================================================
*/

func first<T>(_ items: [T]) -> T { items[0] }

struct Box<T> {
    let value: T
}

func main() {
    print(first([10, 20]))
    print(first(["a", "b"]))
    print(Box(value: "Kasim").value)
}

main()
