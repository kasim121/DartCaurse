/*
==========================================================
HOW TO RUN
  swift 01_struct_class.swift
==========================================================
SPEAKING ANSWER

WHAT IS A STRUCT
A struct is a value type.
When we copy it, we get a new value.
Changing the copy does not change the original.

WHAT IS A CLASS
A class is a reference type.
Two variables can share one object.
Changing through one name changes the other.

DIFFERENCE
struct copies the value.
class shares the same object.

Interview:
"I use struct for data like User.
I use class when I need shared identity."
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
