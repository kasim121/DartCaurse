/*
HOW TO RUN: swift missing_number.swift
*/
func missing(_ nums: [Int]) -> Int {
    let n = nums.count
    return n * (n + 1) / 2 - nums.reduce(0, +)
}

func main() {
    print(missing([3, 0, 1]))
}

main()
