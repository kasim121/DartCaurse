/*
==========================================================
HOW TO RUN
  swift 01_let_vs_var.swift
==========================================================
WHAT IS LET
let means a variable can be assigned only once.
Its value can be decided at runtime, but after assigning it,
we cannot change it.

WHAT IS VAR
var means a variable can be assigned again.

SWIFT HAS NO DART CONST
Swift does not have const like Dart.
let is assigned only once, like Dart final / Kotlin val.
For a type-level fixed value I use static let.
==========================================================
*/

import Foundation

/* WITHOUT LET — can change */
struct App {
    static let appName = "eHRMS"
}

func main() {
    var name = "Kasim"
    name = "Ali"
    print(name)

    /* WITH LET — cannot change */
    let city = "Pune"
    /* city = "Mumbai" */
    print(city)

    /* runtime let — like DateTime.now() */
    let now = Date()
    print(now)

    /* type-level fixed value */
    print(App.appName)
}

main()
