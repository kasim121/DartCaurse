/*
==========================================================
HOW TO RUN
  swift 01_array_set_dictionary.swift
==========================================================
Array      = ordered, can have duplicates
Set        = unique
Dictionary = key to value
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
