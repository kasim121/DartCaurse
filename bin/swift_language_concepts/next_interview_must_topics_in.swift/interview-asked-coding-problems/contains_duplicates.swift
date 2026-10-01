/*
HOW TO RUN: swift contains_duplicates.swift
*/
func hasDuplicate(_ nums: [Int]) -> Bool { Set(nums).count != nums.count }

func main() {
    print(hasDuplicate([1, 2, 3, 1]))
    print(hasDuplicate([1, 2, 3]))
}

main()
