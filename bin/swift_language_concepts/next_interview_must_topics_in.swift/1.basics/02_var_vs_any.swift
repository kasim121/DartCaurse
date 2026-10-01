/*
==========================================================
HOW TO RUN
  swift 02_var_vs_any.swift
==========================================================
var infers type from the first value. Type stays fixed.
Any can hold different types. Type is checked at runtime.
==========================================================
*/

func main() {
    var count = 10
    print("var count = \(count)")
    /* count = "ten" */

    var value: Any = 42
    print(value)
    value = "Forty-two"
    print(value)
    value = true
    print(value)
}

main()
