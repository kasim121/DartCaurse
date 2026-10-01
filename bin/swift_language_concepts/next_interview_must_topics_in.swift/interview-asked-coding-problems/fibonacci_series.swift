/*
HOW TO RUN: swift fibonacci_series.swift
*/
func fib(_ n: Int) -> [Int] {
    var out = [0, 1]
    while out.count < n { out.append(out[out.count - 1] + out[out.count - 2]) }
    return Array(out.prefix(n))
}

func main() {
    print(fib(8))
}

main()
