/*
==========================================================
HOW TO RUN
  swift apply_vs_spread.swift
==========================================================
Swift has no Dart cascade ...
We set properties on the same object, then call a method.
+ concatenates arrays (like Dart spread).
==========================================================
*/

class User {
    var name = ""
    var age = 0
    func printUser() { print("Name: \(name), Age: \(age)") }
}

func main() {
    let user = User()
    user.name = "Kasim"
    user.age = 30
    user.printUser()

    let list1 = [1, 2, 3]
    let list2 = [4, 5, 6]
    print(list1 + list2)
}

main()
