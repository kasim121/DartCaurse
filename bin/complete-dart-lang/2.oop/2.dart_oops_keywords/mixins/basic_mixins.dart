// with:	To apply a mixin to a class.
// on:	To restrict the types of classes a mixin can be applied to.
// implements:	To enforce implementation of abstract methods in an interface or mixin.

mixin Swim {
  void swim() {
    print("Swimming");
  }
}

mixin Fly {
  void fly() {
    print("Flying");
  }
}

class Bird with Fly {
  void speak() {
    print("Bird is chirping");
  }
}

class Fish with Swim {
  void speak() {
    print("Fish is bubbling");
  }
}

void main() {
  Bird bird = Bird();
  bird.fly(); // Output: Flying

  Fish fish = Fish();
  fish.swim(); // Output: Swimming
}
