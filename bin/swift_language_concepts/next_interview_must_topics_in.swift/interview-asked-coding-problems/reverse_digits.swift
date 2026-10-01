/*
HOW TO RUN: swift reverse_digits.swift
*/
func reverseDigits(_ n: Int) -> Int {
    var x = n
    var r = 0
    while x != 0 {
        r = r * 10 + x % 10
        x /= 10
    }
    return r
}

func main() {
    print(reverseDigits(1234))
}

main()
