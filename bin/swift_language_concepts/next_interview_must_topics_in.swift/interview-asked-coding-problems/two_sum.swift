/*
HOW TO RUN: swift two_sum.swift
*/
func twoSum(_ nums: [Int], _ target: Int) -> [Int] {
    var seen: [Int: Int] = [:]
    for (i, n) in nums.enumerated() {
        if let j = seen[target - n] { return [j, i] }
        seen[n] = i
    }
    return []
}

func main() {
    print(twoSum([2, 7, 11, 15], 9))
}

main()
