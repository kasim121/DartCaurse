/*
==========================================================
HOW TO RUN
  swift 01_optionals.swift
==========================================================
SPEAKING ANSWER

WHAT IS AN OPTIONAL
An optional helps us handle nil values in Swift in a safe way.
If I write String name, it cannot contain nil.

If nil is possible, I use String? name, which means
the variable can contain either a String or nil.

??      means use a default if it is nil
?.      means call only if it is not nil
!       means I am sure it is not nil
if let  unwraps safely. If it is a value, we use it.
==========================================================
*/

func main() {
    var name: String = "Kasim"
    print(name)

    var city: String? = nil
    print(city ?? "empty")
    print(city?.count as Any)

    city = "Pune"
    if let c = city {
        print("if let \(c)")
    }
}

main()
