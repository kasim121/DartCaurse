/*
HOW TO RUN: swift swap_two_numbers_without_temp.swift
*/

func main() {
    var a = 5
    var b = 9
    a = a + b
    b = a - b
    a = a - b
    print("a=\(a) b=\(b)")
}

main()
