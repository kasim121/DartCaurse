/*
==========================================================
HOW TO RUN
  swift 06_extension.swift
==========================================================
An extension adds new functions to an existing type
without changing the original type.
==========================================================
*/

extension String {
    var isEmail: Bool { contains("@") }
}

extension Int {
    var square: Int { self * self }
}

func main() {
    print("kasim@gmail.com".isEmail)
    print(10.square)
}

main()
