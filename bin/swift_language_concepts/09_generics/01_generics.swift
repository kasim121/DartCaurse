/*
==========================================================
HOW TO RUN
  swift 01_generics.swift
==========================================================
Generics: one function / type works for many types.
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
