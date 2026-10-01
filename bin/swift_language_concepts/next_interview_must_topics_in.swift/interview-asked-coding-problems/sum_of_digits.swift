/*
HOW TO RUN: swift sum_of_digits.swift
*/
func sumDigits(_ n: Int) -> Int {
    var x = n
    var s = 0
    while x != 0 {
        s += x % 10
        x /= 10
    }
    return s
}

func main() {
    print(sumDigits(1234))
}

main()
