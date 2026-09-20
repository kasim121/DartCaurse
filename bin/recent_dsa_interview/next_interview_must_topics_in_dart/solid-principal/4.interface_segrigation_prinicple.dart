// ❌ WITHOUT ISP

abstract class WithoutISPAnimal {
  void eat();
  void walk();
  void fly();
}

class WithoutISPDog implements WithoutISPAnimal {
  @override
  void eat() {
    print("Dog is eating");
  }

  @override
  void walk() {
    print("Dog is walking");
  }

  @override
  void fly() {
    // Dog does not need fly()
  }
}


// ✅ WITH ISP

abstract class Animal {
  void eat();
}

abstract class WalkingAnimal {
  void walk();
}

abstract class FlyingAnimal {
  void fly();
}

class Dog implements Animal, WalkingAnimal {
  @override
  void eat() {
    print("Dog is eating");
  }

  @override
  void walk() {
    print("Dog is walking");
  }
}

class Bird implements Animal, FlyingAnimal {
  @override
  void eat() {
    print("Bird is eating");
  }

  @override
  void fly() {
    print("Bird is flying");
  }
}

void main() {
  // ❌ Without ISP
  var dogWithoutISP = WithoutISPDog();

  dogWithoutISP.eat();
  dogWithoutISP.walk();
  dogWithoutISP.fly();

  print("");

  // ✅ With ISP
  var dog = Dog();

  dog.eat();
  dog.walk();

  var bird = Bird();

  bird.eat();
  bird.fly();
}