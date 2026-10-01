/*
==========================================================
HOW TO RUN
  swift 3.inheritance.swift
==========================================================
Inheritance: class Dog: Animal
==========================================================
*/

class Animal {
    func eat() { print("Animal eats") }
}

class Dog: Animal {
    func bark() { print("Dog barks") }
}

class Cat: Animal {
    func meow() { print("Cat meows") }
}

func main() {
    let dog = Dog()
    dog.eat()
    dog.bark()
    let cat = Cat()
    cat.eat()
    cat.meow()
}

main()
