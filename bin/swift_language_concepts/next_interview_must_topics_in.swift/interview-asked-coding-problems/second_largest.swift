/*
HOW TO RUN: swift second_largest.swift
*/
func secondLargest(_ nums: [Int]) -> Int {
    Array(Set(nums)).sorted(by: >)[1]
}

func main() {
    print(secondLargest([10, 5, 20, 20, 8]))
}

main()
