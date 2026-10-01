/*
HOW TO RUN: swift prime_numbers.swift
*/
func isPrime(_ n: Int) -> Bool {
    if n < 2 { return false }
    var i = 2
    while i * i <= n {
        if n % i == 0 { return false }
        i += 1
    }
    return true
}

func main() {
    print((2...20).filter { isPrime($0) })
}

main()
