/*
==========================================================
HOW TO RUN
  swift 04_unicode.swift
==========================================================
A Unicode scalar is the unique number of a character.
==========================================================
*/

func main() {
    let text = "A₹अ😀"
    for s in text.unicodeScalars {
        print("\(s) = \(s.value)")
    }
}

main()
