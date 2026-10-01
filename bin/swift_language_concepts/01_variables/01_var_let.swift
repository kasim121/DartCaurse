/*
==========================================================
HOW TO RUN
  swift 01_var_let.swift
==========================================================
SPEAKING ANSWER

WHAT IS VAR
var means a variable can be assigned again.
We use var when the value must change.

WHAT IS LET
let means a variable can be assigned only once.
After assigning it, we cannot change it.

Swift has no Dart-style const. For a shared fixed name
we use static let inside a type.

DIFFERENCE
The main difference is that var can change,
and let is assigned only once.
==========================================================
*/

struct App {
    static let name = "eHRMS"
}

func main() {
    var city = "Pune"
    city = "Mumbai"
    print(city)

    let name = "Kasim"
    /* name = "Ali" */
    print(name)
    print(App.name)
}

main()
