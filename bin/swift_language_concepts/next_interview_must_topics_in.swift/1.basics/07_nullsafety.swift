/*
==========================================================
HOW TO RUN
  swift 07_nullsafety.swift
==========================================================
Null Safety helps us handle nil in Swift in a safe way.
String cannot be nil. String? can be String or nil.
?  = optional
?? = default if nil
?. = call only if not nil
!  = I am sure it is not nil
==========================================================
*/

func main() {
    var name: String = "Kasim"
    print(name)
    /* name = nil */

    var city: String? = "Pune"
    city = nil
    print(city ?? "empty")
    print(city?.count as Any)
}

main()
