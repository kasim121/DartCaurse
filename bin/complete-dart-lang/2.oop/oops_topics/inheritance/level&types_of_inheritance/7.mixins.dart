/*

Mixins: A Replacement for Multiple Inheritance
Mixins are a way of reusing a class's functionality in multiple classes without using traditional inheritance.
*/
mixin Flyer {
  void fly() {
    print("Flying in the sky!");
  }
}

mixin Swimmer {
  void swim() {
    print("Swimming in the water!");
  }
}

class Bird with Flyer {}

class Fish with Swimmer {}

class Duck with Flyer, Swimmer {}

void main() {
  Bird bird = Bird();
  bird.fly(); // Output: Flying in the sky!

  Fish fish = Fish();
  fish.swim(); // Output: Swimming in the water!

  Duck duck = Duck();
  duck.fly(); // Output: Flying in the sky!
  duck.swim(); // Output: Swimming in the water!
}
