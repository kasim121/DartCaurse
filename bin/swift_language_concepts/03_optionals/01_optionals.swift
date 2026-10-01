/*
==========================================================
HOW TO RUN
  swift 01_optionals.swift
==========================================================
String cannot be nil.
String? can be String or nil.
??  default
?.  call if not nil
!   I am sure it is not nil
if let / guard let unwrap safely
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
