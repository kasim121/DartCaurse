/*
HOW TO RUN: swift palindrom_check.swift
*/
func isPalindrome(_ s: String) -> Bool { s == String(s.reversed()) }

func main() {
    print(isPalindrome("level"))
    print(isPalindrome("swift"))
}

main()
