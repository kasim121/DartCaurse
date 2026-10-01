/*
==========================================================
HOW TO RUN
  swift 03_any_tuple.swift
==========================================================
Any = any type
Tuple = group of values
Void = no useful return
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
