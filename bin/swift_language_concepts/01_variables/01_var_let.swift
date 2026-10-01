/*
==========================================================
HOW TO RUN
  swift 01_var_let.swift
==========================================================
var = can change
let = assigned once
No Dart const. Use let / static let.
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
