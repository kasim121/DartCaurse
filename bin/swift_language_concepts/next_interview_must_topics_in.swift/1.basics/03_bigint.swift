/*
==========================================================
HOW TO RUN
  swift 03_bigint.swift
==========================================================
Int is for normal whole numbers.
Swift Int is 64-bit here. For huge numbers we can use
Decimal or a string of digits.
==========================================================
*/

func main() {
    print("max Int: \(Int.max)")
    let huge = "123456789012345678901234567890"
    print("huge digits: \(huge)")
    print("42 + 8 = \(42 + 8)")
}

main()
