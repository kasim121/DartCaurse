/*
==========================================================
HOW TO RUN
  swift 01_struct_class.swift
==========================================================
struct = value type. Copy is a new value.
class  = reference type. Two vars can share one object.
==========================================================
*/

struct UserStruct {
    var name: String
}

class UserClass {
    var name: String
    init(_ name: String) { self.name = name }
}

func main() {
    let a = UserStruct(name: "Kasim")
    var b = a
    b.name = "Ali"
    print("struct a \(a.name) b \(b.name)")

    let c = UserClass("Kasim")
    let d = c
    d.name = "Ali"
    print("class c \(c.name) d \(d.name)")
}

main()
