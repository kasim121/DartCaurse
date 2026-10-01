/*
==========================================================
HOW TO RUN
  swift struct.swift
==========================================================
WHAT IS STRUCT
struct is a value type.
It holds data. Copy is a new value, not a shared object.
==========================================================
*/

struct User {
    let name: String
    var age: Int
}

func main() {
    var u = User(name: "Kasim", age: 30)
    print(u)
    u.age = 31
    print(u)
}

main()
