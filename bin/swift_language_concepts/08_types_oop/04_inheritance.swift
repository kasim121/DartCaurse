/*
==========================================================
HOW TO RUN
  swift 04_inheritance.swift
==========================================================
SPEAKING ANSWER

WHAT IS INHERITANCE
Inheritance means a child class gets behavior from a parent.
We write class Child: Parent.
override changes the parent method in the child.

Interview:
"Only class supports inheritance in Swift.
struct cannot inherit from another struct."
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
