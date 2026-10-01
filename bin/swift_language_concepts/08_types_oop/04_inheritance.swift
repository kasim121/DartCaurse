/*
==========================================================
HOW TO RUN
  swift 04_inheritance.swift
==========================================================
class Child: Parent
override changes the parent method.
==========================================================
*/

class Animal {
    func speak() { print("animal") }
}

class Dog: Animal {
    override func speak() { print("bark") }
}

func main() {
    Dog().speak()
}

main()
