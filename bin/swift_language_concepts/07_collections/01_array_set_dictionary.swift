/*
==========================================================
HOW TO RUN
  swift 01_array_set_dictionary.swift
==========================================================
SPEAKING ANSWER

WHAT IS ARRAY
Array is ordered. It can have duplicates.

WHAT IS SET
Set stores unique values only.

WHAT IS DICTIONARY
Dictionary stores a key to a value.

Interview:
"I use Array for order, Set for unique,
and Dictionary for lookup by key."
==========================================================
*/

func main() {
    var list = [1, 2, 2]
    list.append(3)
    print(list)

    let set: Set = [1, 2, 2]
    print(set)

    let map = ["name": "Kasim", "city": "Pune"]
    print(map["name"] ?? "")
}

main()
