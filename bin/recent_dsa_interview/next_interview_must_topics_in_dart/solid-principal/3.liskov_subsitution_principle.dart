// ❌ WITHOUT LSP

class WithoutLSPBird {
  void eat() {
    print("Bird is eating");
  }

  void fly() {
    print("Bird is flying");
  }
}

class WithoutLSPSparrow extends WithoutLSPBird {}

class WithoutLSPPenguin extends WithoutLSPBird {
  @override
  void fly() {
    throw Exception("Penguin cannot fly");
  }
}

void makeBirdFly(WithoutLSPBird bird) {
  bird.fly();
}


// ✅ WITH LSP

abstract class Bird {
  void eat();
}

abstract class FlyingBird {
  void fly();
}

class Sparrow implements Bird, FlyingBird {
  @override
  void eat() {
    print("Sparrow is eating");
  }

  @override
  void fly() {
    print("Sparrow is flying");
  }
}

class Penguin implements Bird {
  @override
  void eat() {
    print("Penguin is eating");
  }
}

void makeBirdEat(Bird bird) {
  bird.eat();
}

void makeFlyingBirdFly(FlyingBird bird) {
  bird.fly();
}

void main() {
  // ❌ Without LSP
  makeBirdFly(WithoutLSPSparrow());

  // This will throw an exception.
  // makeBirdFly(WithoutLSPPenguin());

  print("");

  // ✅ With LSP
  makeBirdEat(Sparrow());
  makeBirdEat(Penguin());

  makeFlyingBirdFly(Sparrow());
}